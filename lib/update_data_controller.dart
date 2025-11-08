import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class UpdateDataController extends GetxController {
  TextEditingController nameEditingController = TextEditingController();
  TextEditingController emailEditingController = TextEditingController();
  late Database db;
  late int id;
  List<Map<String, Object?>> users = [];
  bool isLoading = false;

  Future<void> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'users.db');

    db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
      CREATE TABLE users(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      email TEXT
      )
      ''');
      },
    );
  }

  Future<void> updateUser() async {
    final name = nameEditingController.text.trim();
    final email = emailEditingController.text.trim();

    db.update('users', {'name': name, 'email': email}, where: 'id = ?', whereArgs: [id]);

    Get.back();
  }

  Future<void> searchUserById(int id) async {
    users = await db.query('users', where: 'id = ? ', whereArgs: [id]);
    if (users.isNotEmpty) {
      var user = users.first;
      nameEditingController.text = user['name'] as String;
      emailEditingController.text = user['email'] as String;
    }
  }

  Future<void> _init() async {
    isLoading = true;
    await initDatabase();
    await searchUserById(id);
    isLoading = false;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    id = Get.arguments;
    _init();
  }

  @override
  void onClose() {
    nameEditingController.dispose();
    emailEditingController.dispose();
    super.onClose();
  }
}
