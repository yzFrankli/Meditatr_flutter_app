import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meditatr_new/themes/color.dart';

class Box extends StatelessWidget {
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final Widget? child;

  const Box({
    super.key,
    required this.onTap,
    this.width,
    this.height,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          onTap;
          HapticFeedback.selectionClick();
        },
        splashColor: Colors.deepPurple.withValues(alpha: 0.1),
        highlightColor: Colors.deepPurple.withValues(alpha: 0.05),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: secondaryColor.withValues(alpha: 0.4)),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}