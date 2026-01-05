import 'package:course_recommendation_app/controllers/coursecontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CourseDetailScreen extends StatelessWidget {
  final Map<String, dynamic> course;

  CourseDetailScreen({super.key, required this.course});

  final courseCtrl = Get.put(CourseController());

  @override
  Widget build(BuildContext context) {
    // 🔥 Track VIEW immediately

    WidgetsBinding.instance.addPostFrameCallback((_) {
      courseCtrl.trackAction(course['id'], 'view');
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(course['title'] ?? ''),
        actions: [
          IconButton(
              onPressed: () {
                courseCtrl.trackAction(course['id'], 'bookmark');
              },
              icon: Icon(Icons.bookmark_add_outlined)),
          IconButton(
              onPressed: () {
                courseCtrl.trackAction(course['id'], 'like');
              },
              icon: Icon(Icons.thumb_up_alt_outlined)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              course['title'] ?? '',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 10),
            Text(course['description'] ?? ''),
            const SizedBox(height: 20),
            Text("Level: ${course['level'] ?? 'N/A'}"),
            Text("Platform: ${course['platform'] ?? 'N/A'}"),
            Text("Organization: ${course['organization'] ?? 'N/A'}"),
          ],
        ),
      ),
    );
  }
}
