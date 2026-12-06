import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiHandler {
  static final String apiKey = dotenv.env['API_KEY']!;
  static final String baseURL = dotenv.env['API_URL']!;
  static final String endpoint = dotenv.env['ENDPOINT']!;

  static Future<Map<String, dynamic>> fetchData(File imgFile) async {
    final url = Uri.https(baseURL, endpoint, {'api-key': apiKey});
    final response = await get(url, headers:{'Accept': 'application/json'});

    if(response.statusCode == 200){
      return jsonDecode(response.body) as Map<String,dynamic>;
    }
    else{
      throw Exception('Request failed with status: ${response.statusCode}');
    }
  }
}
