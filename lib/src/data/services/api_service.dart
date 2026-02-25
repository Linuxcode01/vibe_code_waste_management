abstract class ApiService {
  Future<Map<String, dynamic>> get(String path);

  Future<Map<String, dynamic>> post(String path, {Map<String, dynamic>? body});

  Future<Map<String, dynamic>> patch(String path, {Map<String, dynamic>? body});
}

class MockApiService implements ApiService {
  @override
  Future<Map<String, dynamic>> get(String path) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    return <String, dynamic>{'ok': true, 'path': path};
  }

  @override
  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 160));
    return <String, dynamic>{'ok': true, 'path': path, 'body': body};
  }

  @override
  Future<Map<String, dynamic>> patch(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 140));
    return <String, dynamic>{'ok': true, 'path': path, 'body': body};
  }
}
