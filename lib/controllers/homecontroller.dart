import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeController extends GetxController {
  final supabase = Supabase.instance.client;

  final isLoading = false.obs;

  final topCourses = <Map<String, dynamic>>[].obs;
  final trendingCourses = <Map<String, dynamic>>[].obs;

  Future<void> fetchHomeData() async {
    try {
      isLoading.value = true;
      final userid = supabase.auth.currentUser!.id;
      final res = await supabase.functions.invoke(
        'get_recommendations',
        body: {
          'user_id': userid,
        },
      );

      final data = res.data;

      if (data == null || data['courses'] == null) {
        topCourses.clear();
        trendingCourses.clear();
        return;
      }

      // 👇 SAFE CAST
      final List<Map<String, dynamic>> courses =
          List<Map<String, dynamic>>.from(data['courses']);

      // 🔹 Split logic
      const int topCount = 5;

      topCourses.assignAll(
        courses.take(topCount),
      );

      trendingCourses.assignAll(
        courses.skip(topCount),
      );
    } catch (e) {
      print("Home fetch error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    fetchHomeData();
    super.onInit();
  }
}
