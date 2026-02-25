import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../domain/entities/waste_request.dart';
import '../../providers/app_providers.dart';
import '../../widgets/map_preview_card.dart';

class DriverJobDetailScreen extends ConsumerStatefulWidget {
  const DriverJobDetailScreen({super.key, required this.requestId});

  final String requestId;

  @override
  ConsumerState<DriverJobDetailScreen> createState() =>
      _DriverJobDetailScreenState();
}

class _DriverJobDetailScreenState extends ConsumerState<DriverJobDetailScreen> {
  final ImagePicker _imagePicker = ImagePicker();

  String? _afterCleaningImagePath;
  bool _isSubmitting = false;

  Future<void> _captureAfterImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 70,
    );

    if (!mounted || image == null) {
      return;
    }

    setState(() {
      _afterCleaningImagePath = image.path;
    });
  }

  Future<void> _markCompleted() async {
    setState(() {
      _isSubmitting = true;
    });

    try {
      await ref
          .read(requestControllerProvider)
          .completeRequest(
            requestId: widget.requestId,
            afterCleaningImagePath: _afterCleaningImagePath,
          );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Job marked as completed.')));
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to complete job: $error')));
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final requestAsync = ref.watch(requestByIdProvider(widget.requestId));

    return requestAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) {
        return Scaffold(
          appBar: AppBar(title: const Text('Job Detail')),
          body: Center(child: Text('Error: $error')),
        );
      },
      data: (request) {
        if (request == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Job Detail')),
            body: const Center(child: Text('Job not found.')),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Driver Job Detail')),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                MapPreviewCard(
                  title: 'User Pickup Location',
                  location: request.location,
                  height: 180,
                  actionLabel: 'Navigate',
                  onActionTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Open navigation to '
                          '${request.location.latitude.toStringAsFixed(5)}, '
                          '${request.location.longitude.toStringAsFixed(5)}',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                _ImageCard(
                  title: 'Before Cleaning',
                  imageUrl: request.beforeImageUrl,
                ),
                const SizedBox(height: 16),
                _AfterImagePreview(
                  pickedImagePath: _afterCleaningImagePath,
                  uploadedImageUrl: request.afterImageUrl,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _captureAfterImage,
                  icon: const Icon(Icons.camera_alt_rounded),
                  label: const Text('Upload After Cleaning Photo'),
                ),
                const SizedBox(height: 12),
                if (request.status == RequestStatus.accepted)
                  FilledButton.tonal(
                    onPressed: () {
                      ref
                          .read(requestControllerProvider)
                          .startCleaning(widget.requestId);
                    },
                    child: const Text('Mark In Progress'),
                  ),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed:
                      request.status == RequestStatus.completed || _isSubmitting
                      ? null
                      : _markCompleted,
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Mark Job as Completed'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ImageCard extends StatelessWidget {
  const _ImageCard({required this.title, required this.imageUrl});

  final String title;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.network(
            imageUrl,
            width: double.infinity,
            height: 210,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: 210,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: const Icon(Icons.broken_image_outlined),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _AfterImagePreview extends StatelessWidget {
  const _AfterImagePreview({
    required this.pickedImagePath,
    required this.uploadedImageUrl,
  });

  final String? pickedImagePath;
  final String? uploadedImageUrl;

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (pickedImagePath != null) {
      content = Image.file(File(pickedImagePath!), fit: BoxFit.cover);
    } else if (uploadedImageUrl != null) {
      content = Image.network(uploadedImageUrl!, fit: BoxFit.cover);
    } else {
      content = Container(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: const Text('After cleaning photo not uploaded yet.'),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'After Cleaning',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: SizedBox(width: double.infinity, height: 210, child: content),
        ),
      ],
    );
  }
}
