import 'package:flutter/material.dart';
import 'package:guardian_x/shared/widgets/custom_elevated_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding:  EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
Row(children: [
  Container(
    height: 50,
    width: 50,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.grey.shade300,
    ),
    child:Image.network("assets/icons/d93062a2631b301001a3fb77b3b6044f86c4dc7b.png"),
  ),
  const SizedBox(width: 15),
Text( "Welcome, manar!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.black),),

],),
            const SizedBox(height: 50),

            // Card الكبيرة فوق
            camera_button(),

            const SizedBox(height: 40),

            Center(
              child: const Text(
                "History",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                ),
              ),
            ),

            const SizedBox(height: 20),

            // مربعات تحت
             Column(
              children: List.generate(
                4,
                (index) => Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey.shade200,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

