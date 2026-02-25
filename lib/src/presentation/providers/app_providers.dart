import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/date_utils.dart';
import '../../data/repositories/in_memory_auth_repository.dart';
import '../../data/repositories/in_memory_driver_tracking_repository.dart';
import '../../data/repositories/in_memory_media_repository.dart';
import '../../data/repositories/in_memory_waste_request_repository.dart';
import '../../data/seed/seed_data.dart';
import '../../domain/entities/app_session.dart';
import '../../domain/entities/driver_profile.dart';
import '../../domain/entities/geo_point.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/waste_request.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/driver_tracking_repository.dart';
import '../../domain/repositories/media_repository.dart';
import '../../domain/repositories/waste_request_repository.dart';
import '../controllers/app_session_controller.dart';
import '../controllers/request_controller.dart';

enum DriverHistoryRange { all, today, week, month }

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final repository = InMemoryAuthRepository();
  ref.onDispose(repository.dispose);
  return repository;
});

final appSessionProvider =
    StateNotifierProvider<AppSessionController, AppSession>((ref) {
      return AppSessionController(ref.watch(authRepositoryProvider));
    });

final userProfileProvider = StateProvider<UserProfile>(
  (ref) => SeedData.userProfile,
);

final driverProfileProvider = StateProvider<DriverProfile>(
  (ref) => SeedData.driverProfile,
);

final wasteRequestRepositoryProvider = Provider<WasteRequestRepository>((ref) {
  final repository = InMemoryWasteRequestRepository(
    seedRequests: SeedData.requests(),
  );
  ref.onDispose(repository.dispose);
  return repository;
});

final mediaRepositoryProvider = Provider<MediaRepository>((ref) {
  return InMemoryMediaRepository();
});

final driverTrackingRepositoryProvider = Provider<DriverTrackingRepository>((
  ref,
) {
  return InMemoryDriverTrackingRepository(
    seedLocations: <String, GeoPoint>{
      SeedData.driverProfile.id: SeedData.driverStartLocation,
    },
  );
});

final requestControllerProvider = Provider<RequestController>((ref) {
  return RequestController(
    requestRepository: ref.watch(wasteRequestRepositoryProvider),
    mediaRepository: ref.watch(mediaRepositoryProvider),
  );
});

final requestsProvider = StreamProvider<List<WasteRequest>>((ref) {
  return ref.watch(wasteRequestRepositoryProvider).watchRequests();
});

final todayRequestsProvider = Provider<AsyncValue<List<WasteRequest>>>((ref) {
  final userId = ref.watch(userProfileProvider).id;
  final now = DateTime.now();
  return ref.watch(requestsProvider).whenData((requests) {
    return requests
        .where((request) => request.userId == userId)
        .where((request) => isSameDay(request.createdAt, now))
        .toList();
  });
});

final userHistoryStatusFilterProvider = StateProvider<RequestStatus?>(
  (ref) => null,
);

final userHistoryRequestsProvider = Provider<AsyncValue<List<WasteRequest>>>((
  ref,
) {
  final userId = ref.watch(userProfileProvider).id;
  final selectedStatus = ref.watch(userHistoryStatusFilterProvider);

  return ref.watch(requestsProvider).whenData((requests) {
    final history = requests
        .where((request) => request.userId == userId)
        .where((request) => !isSameDay(request.createdAt, DateTime.now()))
        .where((request) {
          if (selectedStatus == null) {
            return true;
          }
          return request.status == selectedStatus;
        })
        .toList();

    return history;
  });
});

final requestByIdProvider = Provider.family<AsyncValue<WasteRequest?>, String>((
  ref,
  requestId,
) {
  return ref.watch(requestsProvider).whenData((requests) {
    for (final request in requests) {
      if (request.id == requestId) {
        return request;
      }
    }
    return null;
  });
});

class DriverOnlineController extends StateNotifier<bool> {
  DriverOnlineController({
    required DriverTrackingRepository trackingRepository,
    required String driverId,
  }) : _trackingRepository = trackingRepository,
       _driverId = driverId,
       super(trackingRepository.isOnline(driverId));

  final DriverTrackingRepository _trackingRepository;
  final String _driverId;

  Future<void> setOnline(bool isOnline) async {
    state = isOnline;
    await _trackingRepository.setOnline(
      driverId: _driverId,
      isOnline: isOnline,
    );
  }
}

final driverOnlineProvider =
    StateNotifierProvider<DriverOnlineController, bool>((ref) {
      final driverId = ref.watch(driverProfileProvider).id;
      return DriverOnlineController(
        trackingRepository: ref.watch(driverTrackingRepositoryProvider),
        driverId: driverId,
      );
    });

final driverLocationProvider = StreamProvider<GeoPoint>((ref) {
  final driver = ref.watch(driverProfileProvider);
  ref.watch(driverOnlineProvider);
  return ref
      .watch(driverTrackingRepositoryProvider)
      .watchDriverLocation(driver.id);
});

final incomingRequestProvider = Provider<AsyncValue<WasteRequest?>>((ref) {
  final isOnline = ref.watch(driverOnlineProvider);
  final driverId = ref.watch(driverProfileProvider).id;

  return ref.watch(requestsProvider).whenData((requests) {
    if (!isOnline) {
      return null;
    }

    final pendingRequests = requests.where((request) {
      return request.status == RequestStatus.pending ||
          (request.status == RequestStatus.accepted &&
              request.driverId == driverId);
    });

    if (pendingRequests.isEmpty) {
      return null;
    }

    return pendingRequests.first;
  });
});

final driverAcceptedRequestsProvider = Provider<AsyncValue<List<WasteRequest>>>(
  (ref) {
    final driverId = ref.watch(driverProfileProvider).id;

    return ref.watch(requestsProvider).whenData((requests) {
      return requests.where((request) {
        final isMine = request.driverId == driverId;
        final isActive =
            request.status == RequestStatus.accepted ||
            request.status == RequestStatus.cleaning;
        return isMine && isActive;
      }).toList();
    });
  },
);

final driverHistoryRangeProvider = StateProvider<DriverHistoryRange>(
  (ref) => DriverHistoryRange.all,
);

final driverHistoryRequestsProvider = Provider<AsyncValue<List<WasteRequest>>>((
  ref,
) {
  final driverId = ref.watch(driverProfileProvider).id;
  final range = ref.watch(driverHistoryRangeProvider);
  final now = DateTime.now();

  return ref.watch(requestsProvider).whenData((requests) {
    final completed = requests.where((request) {
      return request.driverId == driverId &&
          request.status == RequestStatus.completed;
    });

    return completed.where((request) {
      final date = request.completedAt ?? request.createdAt;

      switch (range) {
        case DriverHistoryRange.all:
          return true;
        case DriverHistoryRange.today:
          return isSameDay(date, now);
        case DriverHistoryRange.week:
          return now.difference(date).inDays <= 7;
        case DriverHistoryRange.month:
          return now.difference(date).inDays <= 30;
      }
    }).toList();
  });
});
