import 'package:flutter/material.dart';
import '../utils/food_data.dart';
import '../widget/food_item.dart';

class FoodListView extends StatelessWidget {
  const FoodListView({super.key});

  @override
  Widget build(BuildContext context) {
    final foods = FoodData.foods;

    return Scaffold(
      appBar: AppBar(
        title: const Text("DANH SÁCH MÓN ĂN"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: ListView(
        children: [

          const SizedBox(height: 10),

          const Center(
            child: Text(
              "MSSV: 6451071087",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Center(
            child: Text(
              "Họ và tên: Nguyễn Đức Vinh",
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ),

          const SizedBox(height: 10),

          ...foods.map((food) => FoodItem(food: food)).toList(),

        ],
      ),
    );
  }
}