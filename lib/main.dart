import 'package:cataxia/api_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:lottie/lottie.dart';
import 'dart:io';

Future<void> initialize() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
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
    bool isLoading = false;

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

    Future<void> submitPhoto() async{
      setState(() {
        isLoading = true;
      });
      try{
        Map<String, dynamic> data = await ApiHandler.fetchData(File('assets/Lily.jpg'));
        if(!context.mounted) return;
        Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => Results(info: checkboxItems, data: data)));
      }
      finally {
        setState(() {
        isLoading = false;
        });
      }
    }

    return Scaffold(
      body: isLoading ?
      //Fetching Data & Loading Results
      Center(child: Lottie.asset("assets/CatLoader.json", fit: BoxFit.scaleDown))
      :
      //Data to Fetch
      SafeArea(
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
                  ? Image.asset("assets/Lily.jpg", fit: BoxFit.cover)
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

class Results extends StatelessWidget{

  final Map<String, bool> info;
  final Map<String, dynamic> data;
  bool isLoading = true;


  Results ({super.key, required this.info, required this.data});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
        SafeArea(
          child:
            Column(
              children: [
                Container(
                  width: 200,
                  height: 200,
                  child: Image.asset("assets/Lily.jpg", fit: BoxFit.cover)
                ),
                Row(
                  children: [
                    Column(
                      children: [
                        Text("Matched Name: "),
                        Spacer(),
                        if (info["CommonNames"]!) ...[ Text("Additional Common Names: "), Spacer()],
                        if (info["SciNameAndGenus"]!) ...[Text("Scientific Name & Family: "), Spacer()],
                        if (info["ToxicPrinciple"]!) ...[Text("Scientific Name & Family: "), Spacer()],
                        Text("Symptoms:"),
                        Spacer(flex: 2)
                      ],
                    ),
                    Column(
                      children: [
                      //Retrieved Info
                      ],
                    )
                  ],
                )
              ],
            )
        )
    );
  }
}
