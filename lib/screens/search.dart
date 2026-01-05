import 'package:course_recommendation_app/controllers/searchcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'coursedetailscreen.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  final ctrl = Get.put(Search_Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Courses"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search by title, domain, skill...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: ctrl.searchCourses,
            ),
          ),

          Expanded(
            child: Obx(() {
              if (ctrl.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (ctrl.results.isEmpty) {
                return const Center(child: Text("No results"));
              }

              return ListView.builder(
                itemCount: ctrl.results.length,
                itemBuilder: (context, index) {
                  final course = ctrl.results[index];

                  return Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    child: ListTile(
                      title: Text(course['title'] ?? ''),
                      subtitle: Text(
                        course['organization'] ??
                            course['platform'] ??
                            '',
                      ),
                      trailing: Text(course['level'] ?? ''),
                      onTap: () {
                        Get.to(
                          () => CourseDetailScreen(course: course),
                        );
                      },
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
