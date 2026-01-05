import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InterestController extends GetxController {
  final supabase = Supabase.instance.client;

  final domains = [].obs;
  final technologies = [].obs;

  @override
  void onInit() {
    fetchDomains();
    fetchTechnologies();
    super.onInit();
  }

  Future<void> fetchDomains() async {
    final res = await supabase.from('domains').select();
    domains.value = res;
  }

  Future<void> fetchTechnologies() async {
    final res = await supabase.from('technologies').select();
    technologies.value = res;
  }
}
