import 'package:cataxia/api_handler.dart';
import 'package:cataxia/database_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:lottie/lottie.dart';
import 'dart:io';

//Ensure environment variables are loaded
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

//1st screen. Select a plant photo to identify and additional information to retrieve from database.
class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

//Checkbox States
class CheckboxItems{
  static bool sciNameAndFamily = false;
  static bool toxicPrinciple = false;
  static bool commonNames = false;
}

class _HomeScreenState extends State<HomeScreen>{

    bool imageSelectedFromGallery = false;
    bool showImage = false;
    bool isLoading = false;

  @override
  Widget build(BuildContext context){
    void toggleCheckbox(String option){
        setState(() {
        switch(option){
          case 'SciNameAndFamily': CheckboxItems.sciNameAndFamily = !CheckboxItems.sciNameAndFamily;
          case 'ToxicPrinciple': CheckboxItems.toxicPrinciple = !CheckboxItems.toxicPrinciple;
          case 'CommonNames': CheckboxItems.commonNames = !CheckboxItems.commonNames;
        }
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
        final data = await ApiHandler.fetchData(File('assets/Lily.jpg'));
        DBHelper.makeQuery(data: data);
        if(!context.mounted) return;
        Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => Results()));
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
      //Data Fetched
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
              title: const Text("Scientific Name and Family"),
              value: CheckboxItems.sciNameAndFamily,
              onChanged: (value) => toggleCheckbox("SciNameAndFamily"),
            ),
            CheckboxListTile(
              title: const Text("Toxic Principle"),
              value: CheckboxItems.toxicPrinciple,
              onChanged: (value) => toggleCheckbox("ToxicPrinciple"),
            ),
            CheckboxListTile(
              title: const Text("Additonal Common Names"),
              value: CheckboxItems.commonNames,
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

  const Results ({super.key});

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
                        CheckboxItems.commonNames ? Text("All Common Names: ") : Text("Common Name: "),
                        Spacer(),
                        if (CheckboxItems.sciNameAndFamily) ...[Text("Scientific Name & Family: "), Spacer()],
                        if (CheckboxItems.toxicPrinciple) ...[Text("Toxic Principle: "), Spacer()],
                        Text("Symptoms:"),
                        Spacer(flex: 2)
                      ],
                    ),
                    Column( //Retrieved Info
                      children: [
                      CheckboxItems.commonNames ? Text(DBResults.names!.first.values.first.toString()) :
                      Text(DBResults.names!.map((row) => row.values.join('')).join('\n')),
                      Spacer(),
                      if(CheckboxItems.sciNameAndFamily) ...[Text("${DBResults.scientificName}, ${DBResults.family}"), Spacer()],
                      if(CheckboxItems.toxicPrinciple) ...[Text(DBResults.toxicPrinciple!.map((row)=> row.values.join('')).join('\n')), Spacer()],
                      Text(DBResults.symptoms!.map((row) => row.values.join('')).join('\n')),
                      Spacer(flex: 2)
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
