import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widget/profile_avatar.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {

    final user = AppData.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,

        // icon 3 gạch bên trái
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // tạm thời chưa làm gì
          },
        ),

        // icon bên phải
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {},
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "MSSV: 6451071087",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const Text("Họ và tên: Nguyễn Đức Vinh"),

            const SizedBox(height: 20),

            ProfileAvatar(imagePath: user.avatar),

            const SizedBox(height: 20),

            Text(
              user.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              user.email,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              child: const Text("Edit Profile"),
            )

          ],
        ),
      ),
    );
  }
}