import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseController extends GetxController {
  final supabase = Supabase.instance.client;
  final isLoading = false.obs;
  final myCourses = <Map<String, dynamic>>[].obs;
  @override
  void onInit() {
    fetchMyCourses();
    super.onInit();
  }

  Future<void> fetchMyCourses() async {
    isLoading.value = true;

    try {
      final userId = supabase.auth.currentUser!.id;

      // 1️⃣ Fetch user actions
      final activities = await supabase
          .from('user_course_activity')
          .select('course_id')
          .eq('user_id', userId)
          .in_('action', ['bookmark', 'enroll']);

      if (activities.isEmpty) {
        myCourses.clear();
        return;
      }

      final courseIds = activities.map((e) => e['course_id']).toSet().toList();

      // 2️⃣ Fetch course details
      final courses = await supabase.from('courses').select('''
            id,
            title,
            description,
            level,
            domain,
            platform,
            organization,
            image_url,
            ratings,
            students_count,
            created_at
            ''').in_('id', courseIds);

      myCourses.value = List<Map<String, dynamic>>.from(courses);
    } catch (e) {
      myCourses.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> trackAction(String courseId, String action) async {
    final userId = supabase.auth.currentUser!.id;

    print(userId);
    try {
      final res = await supabase.functions.invoke(
        'track_course_action',
        body: {
          'user_id': userId,
          'course_id': courseId,
          'action': action,
        },
        headers: {
          'Authorization':
              'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVmY3BmZG9ob3Jmem5pbGlkbGN3Iiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc2Njg5NzMwNiwiZXhwIjoyMDgyNDczMzA2fQ.FM51J-TG3DCt6rJrG7WOMYnqs8HLkcjjf_buDcBv2m4',
        },
      );

      await supabase.functions.invoke(
        'user_update_fun',
        body: {
          'user_id': supabase.auth.currentUser!.id,
        },
        headers: {
          'Authorization':
              'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVmY3BmZG9ob3Jmem5pbGlkbGN3Iiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc2Njg5NzMwNiwiZXhwIjoyMDgyNDczMzA2fQ.FM51J-TG3DCt6rJrG7WOMYnqs8HLkcjjf_buDcBv2m4',
        },
      );
      fetchMyCourses();
      print('${res.data}');
    } catch (e) {
      print(e);
    }
  }
}
