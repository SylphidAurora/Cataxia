import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

//Retrieves plant ID information
class ApiHandler {
  static final String apiKey = dotenv.env['API_KEY']!;
  static final String baseURL = dotenv.env['API_URL']!;
  static final String endpoint = dotenv.env['ENDPOINT']!;

  static Future<Map<String, dynamic>> fetchData(File imgFile) async {
    final url = Uri.https(baseURL, endpoint, {'api-key': apiKey});

    final request = http.MultipartRequest('POST', url);
    request.headers['Accept'] = 'application/json';
    request.files.add(await http.MultipartFile.fromPath('images', imgFile.path));

    final response = await http.Response.fromStream(await request.send());

    if(response.statusCode == 200){
      return jsonDecode(response.body) as Map<String,dynamic>;
    }
    else{
      throw Exception('Request failed with status: ${response.statusCode}');
    }
  }
}
