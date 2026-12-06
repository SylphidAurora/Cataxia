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
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{

    final Map<String, bool> checkboxItems = {
      "SciNameAndGenus": false,
      "ToxicPrinciple": false,
      "CommonNames": false
    };

    bool imageSelectedFromGallery = false;
    bool showImage = false;

  @override
  Widget build(BuildContext context){
    void toggleCheckbox(String option){
        setState(() {
        checkboxItems[option] = !checkboxItems[option]!;
      });
    }

    void selectPhoto(){
      setState(() {
        imageSelectedFromGallery = true;
      });
    }

    void submitPhoto(){

    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Spacer(),
            Text(
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18.0),
              "You will be provided the name\nand symptoms of the plant identified\n\nYou can select additional information to retrieve.\n",
            ),
            CheckboxListTile(
              title: const Text("Scientific Name and Genus"),
              value: checkboxItems["SciNameAndGenus"],
              onChanged: (value) => toggleCheckbox("SciNameAndGenus"),
            ),
            CheckboxListTile(
              title: const Text("Toxic Principle"),
              value: checkboxItems["ToxicPrinciple"],
              onChanged: (value) => toggleCheckbox("ToxicPrinciple"),
            ),
            CheckboxListTile(
              title: const Text("Additonal Common Names"),
              value: checkboxItems["CommonNames"],
              onChanged: (value) => toggleCheckbox("CommonNames"),
            ),
            Container(
              width: 200,
              height: 200,
              child: showImage
                  ? Image.asset("assets/sampleImage.png", fit: BoxFit.cover)
                  : const SizedBox.shrink(),
            ),
            FilledButton(
              onPressed: selectPhoto,
              child: const Text(
                style: TextStyle(fontSize: 18.0),
                "Select Photo From Gallery",
              ),
            ),
            Spacer(),
            FilledButton(
              onPressed: imageSelectedFromGallery ? submitPhoto : null,
              child: const Text(
                style: TextStyle(fontSize: 18.0),
                "Submit Photo",
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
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
