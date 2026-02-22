import 'package:flutter/material.dart';
import 'package:guardian_x/camera_screen.dart';

/// Reusable ElevatedButton with optional loading spinner
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: isLoading
            ? const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              )
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}
class camera_button extends StatelessWidget {
  const camera_button({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const ProcessingScreen()),
  );
},
      child: Container(
        width: 345.38,
        height: 139,
        decoration:  BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color.fromARGB(255, 5, 5, 5),
        ),
        child: const Center(
          child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text( "Camera", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: Colors.white),),
            ),
            SizedBox(width: 10),
            Image(image:    NetworkImage("assets/images/3ffb1c349d561f3d3b206bb0112cf4f1d7ec5394 (1).png"), height: 139, width: 189,),
          ],)
        ),
      ),
    );
  }
}
