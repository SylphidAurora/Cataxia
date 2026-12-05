import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart';
// import 'dart:convert';
// import 'package:http/http.dart';

Future<void> initialize() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  /*If implemented, also change handling in apiHandler
    //const requiredEnvVars = ['API_KEY', 'API_URL'];
    //if(!dotenv.isEveryDefined(requiredEnvVars)){ throw error }
  */
}

Future<void> main() async {
  await initialize();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Cataxia",
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
