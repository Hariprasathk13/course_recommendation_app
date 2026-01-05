import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileController extends GetxController {
  final supabase = Supabase.instance.client;

  final isLoading = false.obs;
  final profile = Rxn<Map<String, dynamic>>();
  RxList mydomains = [].obs;
  RxList mytechs = [].obs;

  @override
  void onInit() {
    fetchProfile();
    super.onInit();
  }

  Future<void> fetchProfile() async {
    isLoading.value = true;

    try {
      final userId = supabase.auth.currentUser!.id;

      final data =
          await supabase.from('profiles').select('*').eq('id', userId).single();

      profile.value = Map<String, dynamic>.from(data);

      await fetchUserDomains();
      await fetchUsertech();
      print(mydomains);
    } catch (e) {
      profile.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUserDomains() async {
    isLoading.value = true;

    try {
      final userId = supabase.auth.currentUser!.id;

      final res = await supabase.from('user_interests_domains').select('''
            domain_id,
            domains (
              id,
              name
            )
            ''').eq('user_id', userId);

      mydomains.value = res
          .map(
            (e) => e['domains']['name'],
          )
          .toList();
    } catch (e) {
      mydomains.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUsertech() async {
    isLoading.value = true;

    try {
      final userId = supabase.auth.currentUser!.id;

      final res = await supabase.from('user_interests_technologies').select('''
            technology_id,
            technologies (
              id,
              name
            )
            ''').eq('user_id', userId);
      print(res);
      mytechs.value = res
          .map(
            (e) => e['technologies']['name'],
          )
          .toList();
    } catch (e) {
      mytechs.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await supabase.auth.signOut();
      Get.offAllNamed('/login');
    } catch (e) {
      print(e);
    }
  }
}
