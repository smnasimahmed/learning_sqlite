import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:learning_sqlite/update_data_controller.dart';

class UpdateData extends StatelessWidget {
  const UpdateData({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: UpdateDataController(),
      builder: (controller) {
        if (controller.isLoading) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: controller.nameEditingController,
                  decoration: const InputDecoration(labelText: "Name"),
                ),
                TextFormField(
                  controller: controller.emailEditingController,
                  decoration: const InputDecoration(labelText: "Email"),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: controller.updateUser,
                  child: const Text("Update User"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
