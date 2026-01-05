import 'package:course_recommendation_app/controllers/coursecontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'coursedetailscreen.dart';

class MyCoursesScreen extends StatelessWidget {
  MyCoursesScreen({super.key});

  final ctrl = Get.put(CourseController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Courses")),
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (ctrl.myCourses.isEmpty) {
          return const Center(child: Text("No courses yet"));
        }

        return ListView.builder(
          itemCount: ctrl.myCourses.length,
          itemBuilder: (context, index) {
            final course = ctrl.myCourses[index];

            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                title: Text(course['title'] ?? ''),
                subtitle: Text(
                  course['organization'] ?? course['platform'] ?? '',
                ),
                trailing: Text(course['level'] ?? ''),
                onTap: () {
                  Get.to(() => CourseDetailScreen(course: course));
                },
              ),
            );
          },
        );
      }),
    );
  }
}
