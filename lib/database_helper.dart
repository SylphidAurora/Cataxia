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

  List<String> buildQuery(Database db, {required Map<String,bool> querySet}) {
    final String sql;
    final columns = <String>{'common_names', 'symptom'};
    final joins = <String>{
      'LEFT JOIN common_name_lookup cn ON cn.scientific_name = b.scientific_name AND cn.family = b.family',
      'LEFT JOIN clinical_signs_lookup cs ON cs.scientific_name = b.scientific_name AND cs.family = b.family'
    };

    querySet["SciNameAndGenus"]! ? columns.addAll(['scientific_name', 'family']) : null;
    if(querySet["ToxicPrinciple"]!){
      columns.add('toxic_principle');
      joins.add('LEFT JOIN Toxic_Principles_Lookup t ON t.scientific_name = b.scientific_name AND t.family = b.family');
    }

    sql = '''
      SELECT ${columns.join(', ')}
      FROM base b
      ${joins.join('\n')}
      ''';
  }

  Future<List> makeQuery(Database db, {required List<String> columns}) async {
    return await db.rawQuery(

    );
  }
}
