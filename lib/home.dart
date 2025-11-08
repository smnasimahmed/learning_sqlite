import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learning_sqlite/update_data.dart';
import 'home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: const Text("SQLite Learn")),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextFormField(
                  onChanged: (value) => controller.searchUser(),
                  controller: controller.searchController,
                  decoration: const InputDecoration(
                    labelText: "Search",
                    enabledBorder: OutlineInputBorder(),
                  ),
                ),
                TextFormField(
                  controller: controller.nameController,
                  decoration: const InputDecoration(labelText: "Name"),
                ),
                TextFormField(
                  controller: controller.emailController,
                  decoration: const InputDecoration(labelText: "Email"),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: controller.insertUser,
                  child: const Text("Add User"),
                ),
                const SizedBox(height: 20),
                const Divider(),
                Expanded(
                  child: controller.userList.isEmpty
                      ? const Center(child: Text("No users yet"))
                      : ListView.builder(
                          itemCount: controller.userList.length,
                          itemBuilder: (context, index) {
                            final user = controller.userList[index];
                            return InkWell(
                              onTap: () =>
                                  Get.to(() => UpdateData(), arguments: user['id'])
                                      ?.then((_) => controller.fetchUsers())
                                      .then(
                                        (_) => Get.snackbar(
                                          'Success',
                                          'User updated successfully',
                                        ),
                                      ),
                              child: ListTile(
                                trailing: GestureDetector(
                                  onTap: () => controller.deleteUser(user['id']),
                                  child: Icon(Icons.delete),
                                ),
                                title: Text(user['name']),
                                subtitle: Text(user['email']),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
