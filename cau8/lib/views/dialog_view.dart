import 'package:flutter/material.dart';
import '../utils/student_info.dart';

class DialogView extends StatelessWidget {
  const DialogView({super.key});

  void showSimpleDialog(BuildContext context) {

    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: const Text("Choose an option"),

          children: [

            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Selected: Option 1: Proceed")),
                );
              },
              child: const Text("Option 1: Proceed"),
            ),

            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Selected: Option 2: Settings")),
                );
              },
              child: const Text("Option 2: Settings"),
            ),

            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Selected: Option 3: Cancel")),
                );
              },
              child: const Text("Option 3: Cancel"),
            ),

          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Dialog Demo"),
        centerTitle: true,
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

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => showSimpleDialog(context),
              child: const Text("SHOW DIALOG"),
            ),

          ],
        ),
      ),
    );
  }
}