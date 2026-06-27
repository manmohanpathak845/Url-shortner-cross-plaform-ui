import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:url_shortner/utils/constants.dart';

class AppService {
  Future<String?> shortenUrl(String originalUrl) async {
    try {
      final response = await http.post(
        Uri.parse("${AppConstants.baseUrl}/shorten"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"originalUrl": originalUrl}),
      );

      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return data["shortUrl"];
      }

      return null;
    } catch (e) {
      print("Error: $e");
      rethrow;
    }
  }
}
