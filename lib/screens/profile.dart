import 'package:course_recommendation_app/controllers/profilecontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final ctrl = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (ctrl.profile.value == null) {
          return const Center(child: Text("Profile not found"));
        }

        final p = ctrl.profile.value!;
        final mydomains = ctrl.mydomains.value;
        final mytechs = ctrl.mytechs.value;
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Name: ${p['name'] ?? ''}"),
              const SizedBox(height: 8),
              Text("Email: ${p['email'] ?? ''}"),
              const SizedBox(height: 16),
              Text("Domains:"),
              Text((mydomains ?? []).join(', ')),
              const SizedBox(height: 16),
              Text("Technologies:"),
              Text((mytechs ?? []).join(', ')),
              const Spacer(),
              ElevatedButton(
                onPressed: ctrl.logout,
                child: const Text("Logout"),
              )
            ],
          ),
        );
      }),
    );
  }
}
