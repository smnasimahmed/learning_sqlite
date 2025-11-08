import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class HomeController extends GetxController {
  bool isLoading = false;
  late Database db;
  TextEditingController searchController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  List<Map<String, dynamic>> userList = [];

  @override
  void onInit() {
    super.onInit();
    initDatabase();
  }

  Future<void> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'users.db');

    db = await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT
          )
        ''');
      },
    );

    await fetchUsers();
  }

  Future<void> insertUser() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();

    if (name.isEmpty || email.isEmpty) {
      Get.snackbar("Error", "Please enter name and email");
      return;
    }

    await db.insert('users', {'name': name, 'email': email});
    nameController.clear();
    emailController.clear();

    await fetchUsers();
  }

  Future<void> deleteUser(int id) async {
    await db.delete('users', where: 'id = ?', whereArgs: [id]);
    await fetchUsers();
  }

  Future<void> searchUser() async {
    userList = await db.query(
      'users',
      where: 'name LIKE ? OR email LIKE ?',
      whereArgs: ['%${searchController.text}%', '%${searchController.text}%'],
    );
    update();
    // await fetchUsers();
  }

  Future<void> fetchUsers() async {
    final List<Map<String, dynamic>> users = await db.query('users');
    userList = users;
    update();
  }

  @override
  void onClose() {
    searchController.dispose();
    nameController.dispose();
    emailController.dispose();
    db.close();
    super.onClose();
  }
}
