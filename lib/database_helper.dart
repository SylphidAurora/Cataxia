import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:io';

class DBHelper{

  Database? db;

  Future<Database> get database async{
    if(db != null) return db!;
    db = await initDB();
    return db!;
  }

  Future<Database> initDB() async{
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
}
