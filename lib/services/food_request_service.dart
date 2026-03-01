import 'dart:typed_data';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class FoodRequestService {
  static const String _baseUrl = 'https://food-shazam-api-66tn.onrender.com/v1';

  static Future<int?> uploadVideo({
    required Uint8List videoBytes,
    required String fileName,
  }) async {
    final token = await AuthService().getToken();
    if (token == null) throw Exception('Auth token missing');

    final uri = Uri.parse('$_baseUrl/food-requests');
    final request = http.MultipartRequest('POST', uri);

    request.headers.addAll({
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });

    request.files.add(
      http.MultipartFile.fromBytes('video', videoBytes, filename: fileName),
    );

    final response = await request.send();
    final body = await response.stream.bytesToString();

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Upload failed: $body');
    }

    final data = jsonDecode(body);
    return data['data']['id']; // FoodRequest ID
  }
}
