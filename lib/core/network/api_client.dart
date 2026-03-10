import 'package:http/http.dart' as http;

class ApiClient {
  final http.Client client;

  ApiClient(this.client);

  Future<http.Response> get(String url) {
    return client.get(Uri.parse(url));
  }

  Future<http.Response> post(String url, Map body) {
    return client.post(Uri.parse(url), body: body);
  }

  Future<http.Response> patch(String url, Map body) {
    return client.patch(Uri.parse(url), body: body);
  }

  Future<http.Response> delete(String url) {
    return client.delete(Uri.parse(url));
  }
}
