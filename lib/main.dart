import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:lottie/lottie.dart';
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
      home: ImageSelection(),
    );
  }
}

class ImageSelection extends StatefulWidget{
  const ImageSelection({super.key});

  @override
  State<ImageSelection> createState() => _ImageSelectionState();
}

class _ImageSelectionState extends State<ImageSelection>{
  @override
  Widget build(BuildContext context){
    return Scaffold();
  }
}

class AdditionalInfoScreen extends StatefulWidget{
  const AdditionalInfoScreen({super.key});

  @override
  State<AdditionalInfoScreen> createState() => _AdditionalInfoScreenState();
}

class _AdditionalInfoScreenState extends State<AdditionalInfoScreen>{
  @override
  Widget build(BuildContext context){
    return Scaffold();
  }
}

class Loading extends StatelessWidget{

  const Loading ({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Lottie.asset("assets/CatLoader.json", fit: BoxFit.scaleDown));
  }
}

class Results extends StatelessWidget{

  const Results ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
