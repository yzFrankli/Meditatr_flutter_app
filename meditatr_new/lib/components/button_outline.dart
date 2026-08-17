import 'package:flutter/material.dart';

class ButtonOutline extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  
  const ButtonOutline({
    super.key, 
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          // color: Colors.blueGrey, 
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(15)
        ),
        padding: EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // text
            Text(
              text, 
              style: TextStyle(color: Colors.white),
            ),
      
            const SizedBox(width: 10),
      
          ],
        ),
      ),
    );
      
  }
}