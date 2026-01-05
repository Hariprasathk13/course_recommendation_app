import 'package:course_recommendation_app/controllers/authcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final authCtrl = Get.put(AuthController());
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              children: [
                TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(labelText: "Email"),
                ),
                TextField(
                  controller: passCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Password"),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: authCtrl.isLoading.value
                      ? null
                      : () => authCtrl.login(
                            emailCtrl.text.trim(),
                            passCtrl.text.trim(),
                          ),
                  child: authCtrl.isLoading.value
                      ? const CircularProgressIndicator()
                      : const Text("Login"),
                ),
                TextButton(
                  onPressed: () => Get.toNamed('/register'),
                  child: const Text("Create account"),
                )
              ],
            )),
      ),
    );
  }
}
