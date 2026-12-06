//import 'dart:convert';
import 'dart:io';
//import 'package:http/http.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:image_picker/image_picker.dart';

class ApiHandler {
  final String apiKey = dotenv.env['API_KEY'] ?? 'Key_Not_Found';
  final String baseURL = dotenv.env['API_URL'] ?? 'URL_Not_Found';

  Future<Map<String, dynamic>> fetchData(File imgFile) async {
    throw UnimplementedError("TODO: Implement fetchData()");
  }
}
