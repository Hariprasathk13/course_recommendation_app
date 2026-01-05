import 'package:course_recommendation_app/screens/search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/homecontroller.dart';
import 'coursedetailscreen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final homeCtrl = Get.put(HomeController());

  Widget courseCard(Map<String, dynamic> course) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.to(() => SearchScreen()),
          ),
        ],
      ),
      body: Obx(() {
        if (homeCtrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (homeCtrl.topCourses.isEmpty && homeCtrl.trendingCourses.isEmpty) {
          return const Center(child: Text("No courses found"));
        }

        return ListView(
          children: [
            // 🔹 Top Courses
            if (homeCtrl.topCourses.isNotEmpty) ...[
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  "Top Courses",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              ...homeCtrl.topCourses.map(courseCard).toList(),
            ],

            // 🔹 Trending Courses
            if (homeCtrl.trendingCourses.isNotEmpty) ...[
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  "Trending Courses",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              ...homeCtrl.trendingCourses.map(courseCard).toList(),
            ],
          ],
        );
      }),
    );
  }
}
