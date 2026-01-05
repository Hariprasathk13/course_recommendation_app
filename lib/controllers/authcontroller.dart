import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final supabase = Supabase.instance.client;

  final isLoading = false.obs;

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      Get.offAllNamed('/mainshell');
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required List<String> domainIds,
    required List<String> techIds,
  }) async {
    try {
      isLoading.value = true;

      final res = await supabase.auth.signUp(
        email: email,
        password: password,
      );

      final userId = res.user!.id;

      // insert profile
      await supabase.from('profiles').insert({
        'id': userId,
        'name': name,
        'email': email,
      });

      // insert interests
      for (final d in domainIds) {
        await supabase.from('user_interests_domains').insert({
          'user_id': userId,
          'domain_id': d,
        });
      }

      for (final t in techIds) {
        await supabase.from('user_interests_technologies').insert({
          'user_id': userId,
          'technology_id': t,
        });
      }

      Get.offAllNamed('/mainshell');
    } catch (e) {
      // Get.snackbar("Error", e.toString());
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
