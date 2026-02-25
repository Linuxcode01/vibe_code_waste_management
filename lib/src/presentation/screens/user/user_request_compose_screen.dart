import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:location/location.dart';

import '../../../domain/entities/geo_point.dart';
import '../../providers/app_providers.dart';

class UserRequestComposeScreen extends ConsumerStatefulWidget {
  const UserRequestComposeScreen({super.key});

  @override
  ConsumerState<UserRequestComposeScreen> createState() =>
      _UserRequestComposeScreenState();
}

class _UserRequestComposeScreenState
    extends ConsumerState<UserRequestComposeScreen> {
  final ImagePicker _imagePicker = ImagePicker();
  final TextEditingController _addressController = TextEditingController();

  String? _capturedImagePath;
  bool _isSubmitting = false;
  bool _isFetchingLocation = false;

  GeoPoint _location = const GeoPoint(
    latitude: 28.6139,
    longitude: 77.2090,
    address: 'Current location',
  );

  @override
  void initState() {
    super.initState();
    final user = ref.read(userProfileProvider);
    _addressController.text = user.address;
    _location = _location.copyWith(address: user.address);
    _autoFetchLocation();
  }

  Future<void> _captureImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 70,
    );

    if (!mounted || image == null) {
      return;
    }

    setState(() {
      _capturedImagePath = image.path;
    });
  }

  Future<void> _autoFetchLocation() async {
    setState(() {
      _isFetchingLocation = true;
    });

    try {
      final service = Location();
      final locationData = await service.getLocation();

      if (!mounted) {
        return;
      }

      final latitude = locationData.latitude;
      final longitude = locationData.longitude;
      if (latitude != null && longitude != null) {
        setState(() {
          _location = _location.copyWith(
            latitude: latitude,
            longitude: longitude,
          );
        });
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Could not auto-fetch location, using saved address.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isFetchingLocation = false;
        });
      }
    }
  }

  Future<void> _submitRequest() async {
    if (_capturedImagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please capture waste photo first.')),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final user = ref.read(userProfileProvider);
      await ref
          .read(requestControllerProvider)
          .submitRequest(
            user: user,
            imagePath: _capturedImagePath!,
            location: _location.copyWith(
              address: _addressController.text.trim(),
            ),
          );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Waste request submitted successfully.')),
      );
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to submit request: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Waste Request')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: _capturedImagePath == null
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerHighest,
                        ),
                        child: const Center(
                          child: Icon(Icons.camera_alt_rounded, size: 50),
                        ),
                      )
                    : Image.file(File(_capturedImagePath!), fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _captureImage,
              icon: const Icon(Icons.camera_alt_rounded),
              label: const Text('Capture Waste Photo'),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _addressController,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: 'Pickup Address',
                helperText: _isFetchingLocation
                    ? 'Fetching current location...'
                    : 'You can edit this location manually.',
                suffixIcon: IconButton(
                  onPressed: _autoFetchLocation,
                  icon: const Icon(Icons.my_location_rounded),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    const Icon(Icons.place_rounded),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Lat ${_location.latitude.toStringAsFixed(5)} • '
                        'Lng ${_location.longitude.toStringAsFixed(5)}',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _isSubmitting ? null : _submitRequest,
              child: _isSubmitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Submit Request'),
            ),
          ],
        ),
      ),
    );
  }
}
