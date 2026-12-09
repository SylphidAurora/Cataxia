import 'package:cataxia/main.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:io';

class DBHelper{

  static Database? db;

//Initialize database when first needed
  static Future<Database> get database async{
    if(db != null) return db!;
    db = await initDB();
    return db!;
  }

  static Future<Database> initDB() async{
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'cataxia.sqlite.db');

    if(!await File(path).exists()){
      await Directory(dirname(path)).create(recursive: true);
      final data = await rootBundle.load('assets/cataxia.sqlite.db');
      final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
      await File(path).writeAsBytes(bytes, flush: true);
    }
    return await openDatabase(path, readOnly: true);
  }

//Finds the 1st result from the data retrieved by the API handler
  static void parseJsonData(Map<String, dynamic> data){
    final results = data['results'] as List<dynamic>?;

    final firstResult = results?.first as Map<String,dynamic>;
    final species = firstResult['species'];
    final family = species?['family'];

    DBResults.scientificName = species?['scientificNameWithoutAuthor'];
    DBResults.family = family?['scientificNameWithoutAuthor'];
  }

//Takes the 1st result returned from the Plant ID service & retrieves database information.
//Stores the results in the DBResults class.
  static void makeQuery({required Map<String,dynamic> data}) async{
    final db = await database;
    parseJsonData(data);

//Names
    final columns = CheckboxItems.sciNameAndFamily ? ['common_name'] : ['common_name', 'scientific_name', 'family'];

    DBResults.names = await db.query('common_name_lookup',
    columns: columns,
    where: "WHERE scientific_name = ? AND family = ?",
    whereArgs: [DBResults.scientificName, DBResults.family]
    );

//Symptoms
    DBResults.symptoms = await db.query('clinical_signs_lookup',
    columns: ['symptom'],
    where:"WHERE scientific_name = ? AND family = ?",
    whereArgs: [DBResults.scientificName, DBResults.family]
    );

//Optional Toxic Principle query
    if(CheckboxItems.toxicPrinciple){
      DBResults.toxicPrinciple = await db.query('toxic_principle_lookup',
      columns: ['toxic_principle'],
      where: "WHERE scientific_name = ? AND family = ?",
      whereArgs: [DBResults.scientificName, DBResults.family]
      );
    }
  }
}

class DBResults{
  static List<Map<String, Object?>>? names, symptoms, toxicPrinciple;
  static String scientificName = "", family = "";
}
