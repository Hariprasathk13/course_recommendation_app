import 'package:course_recommendation_app/controllers/authcontroller.dart';
import 'package:course_recommendation_app/controllers/intrestcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final authCtrl = Get.put(AuthController());
  final interestCtrl = Get.put(InterestController());

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  final selectedDomains = <String>[].obs;
  final selectedTechs = <String>[].obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Obx(() => SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: "Full Name"),
                ),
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
                const Text("Select Domains"),
                ...interestCtrl.domains.map((d) => CheckboxListTile(
                      title: Text(d['name']),
                      value: selectedDomains.contains(d['id']),
                      onChanged: (_) {
                        selectedDomains.contains(d['id'])
                            ? selectedDomains.remove(d['id'])
                            : selectedDomains.add(d['id']);
                      },
                    )),
                const SizedBox(height: 20),
                const Text("Select Technologies"),
                ...interestCtrl.technologies.map((t) => CheckboxListTile(
                      title: Text(t['name']),
                      value: selectedTechs.contains(t['id']),
                      onChanged: (_) {
                        selectedTechs.contains(t['id'])
                            ? selectedTechs.remove(t['id'])
                            : selectedTechs.add(t['id']);
                      },
                    )),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: authCtrl.isLoading.value
                      ? null
                      : () {
                          authCtrl.register(
                            name: nameCtrl.text.trim(),
                            email: emailCtrl.text.trim(),
                            password: passCtrl.text.trim(),
                            domainIds: selectedDomains,
                            techIds: selectedTechs,
                          );
                        },
                  child: authCtrl.isLoading.value
                      ? const CircularProgressIndicator()
                      : const Text("Register"),
                ),
              ],
            ),
          )),
    );
  }
}
