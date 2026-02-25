import '../models/waste_request_model.dart';

class MockData {
  static List<WasteRequest> todayRequests = [
    WasteRequest(
      id: '1',
      imageUrl: '',
      address: 'MG Road, Delhi',
      createdAt: DateTime.now(),
      status: RequestStatus.pending,
    ),
    WasteRequest(
      id: '2',
      imageUrl: '',
      address: 'Sector 21, Noida',
      createdAt: DateTime.now(),
      status: RequestStatus.accepted,
      driverName: 'Ramesh Kumar',
    ),
  ];

  static List<WasteRequest> historyRequests = List.generate(
    10,
    (index) => WasteRequest(
      id: index.toString(),
      imageUrl: '',
      address: 'Area $index, City',
      createdAt: DateTime.now().subtract(Duration(days: index)),
      status: RequestStatus.completed,
      driverName: 'Driver $index',
    ),
  );
}
