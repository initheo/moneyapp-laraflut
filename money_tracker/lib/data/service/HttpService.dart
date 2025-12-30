import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class HttpService {
  final String baseUrl = "http://127.0.0.1:8000/api/";

  Future<http.Response> get(String endpoint) async {
    final url = Uri.parse(baseUrl + endpoint);
    final response = await http.get(
      url,
      headers: {'Accept': 'application/json'},
    );
    return response;
  }

  Future<http.Response> post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse(baseUrl + endpoint);
    final response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );
    return response;
  }

  Future<http.Response> put(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse(baseUrl + endpoint);
    final response = await http.put(
      url,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );
    return response;
  }

  Future<http.Response> delete(String endpoint) async {
    final url = Uri.parse(baseUrl + endpoint);
    final response = await http.delete(
      url,
      headers: {'Accept': 'application/json'},
    );
    return response;
  }

  Future<http.StreamedResponse> postMultipart(
    String endpoint,
    Map<String, String> fields, {
    File? image,
  }) async {
    final url = Uri.parse(baseUrl + endpoint);
    final request = http.MultipartRequest('POST', url);
    request.headers['Accept'] = 'application/json';
    request.fields.addAll(fields);

    if (image != null) {
      request.files.add(await http.MultipartFile.fromPath('image', image.path));
    }

    return await request.send();
  }

  Future<http.StreamedResponse> postMultipartUpdate(
    String endpoint,
    Map<String, String> fields, {
    File? image,
  }) async {
    final url = Uri.parse(baseUrl + endpoint);
    final request = http.MultipartRequest('POST', url);
    request.headers['Accept'] = 'application/json';
    request.fields.addAll(fields);

    if (image != null) {
      request.files.add(await http.MultipartFile.fromPath('image', image.path));
    }

    return await request.send();
  }
}
