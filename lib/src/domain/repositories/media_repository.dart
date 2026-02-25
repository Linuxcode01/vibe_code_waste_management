abstract class MediaRepository {
  Future<String> uploadImage({
    required String localPath,
    required String folder,
  });
}
