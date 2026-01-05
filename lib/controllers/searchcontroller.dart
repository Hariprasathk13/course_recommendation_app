import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Search_Controller extends GetxController {
  final supabase = Supabase.instance.client;

  final results = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  Future<void> searchCourses(String query) async {
    if (query.trim().length < 2) {
      results.clear();
      return;
    }

    isLoading.value = true;

    try {
      final res = await supabase
          .from('courses')
          .select(
            '''
            id,
            title,
            description,
            level,
            domain,
            skills,
            platform,
            organization,
            image_url,
            ratings,
            students_count,
            created_at
            '''
          )
          .or(
            'title.ilike.%$query%,'
            'description.ilike.%$query%,'
            'domain.ilike.%$query%'
          )
          .order('created_at', ascending: false)
          .limit(20);

      results.value = List<Map<String, dynamic>>.from(res);
    } catch (e) {
      results.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void clear() {
    results.clear();
  }
}
