import 'package:flutter/material.dart';
import '../models/course_model.dart';

class CourseInfo extends StatelessWidget {
  final Course course;

  const CourseInfo({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Image.network(course.image),

        const SizedBox(height: 20),

        Text(
          course.title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          "Instructor: ${course.instructor}",
          style: const TextStyle(fontSize: 16),
        ),

        const SizedBox(height: 15),

        Text(
          course.description,
          style: const TextStyle(fontSize: 14),
        ),

        const SizedBox(height: 25),

        Center(
          child: ElevatedButton(
            onPressed: () {},
            child: const Text("Enroll Now"),
          ),
        ),
      ],
    );
  }
}