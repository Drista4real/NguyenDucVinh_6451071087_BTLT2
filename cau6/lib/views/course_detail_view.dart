import 'package:flutter/material.dart';
import '../utils/course_data.dart';
import '../widget/course_info.dart';

class CourseDetailView extends StatelessWidget {
  const CourseDetailView({super.key});

  @override
  Widget build(BuildContext context) {

    final course = CourseData.course;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Course Detail",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(
          child: Column(
            children: [

              const Text(
                "MSSV: 6451071087",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const Text("Họ và tên: Nguyễn Đức Vinh"),

              const SizedBox(height: 20),

              CourseInfo(course: course),

            ],
          ),
        ),
      ),
    );
  }
}