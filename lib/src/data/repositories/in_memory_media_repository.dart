import '../../domain/repositories/media_repository.dart';

class InMemoryMediaRepository implements MediaRepository {
  @override
  Future<String> uploadImage({
    required String localPath,
    required String folder,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final fileName = DateTime.now().millisecondsSinceEpoch;
    return 'https://storage.example.com/$folder/$fileName.jpg';
  }
}
