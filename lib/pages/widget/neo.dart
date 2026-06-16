import 'package:flutter/material.dart';

class NeoBackButton extends StatelessWidget {

  final Widget child;
  const NeoBackButton({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50, // extra space for shadow
      width: 50,
      child: Center(
        child: Container(
          height: 48,
          width: 48,
          decoration:  BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF2E2E2E),
                Color(0xFF1A1A1A),
              ],
            ),
            boxShadow: [
              // dark shadow (bottom-right)
              BoxShadow(
                color: Colors.black87.withOpacity(0.4),
                offset: Offset(6, 6),
                blurRadius: 6,
                spreadRadius: 0,
              ),

              // light highlight (top-left)
              BoxShadow(
                color: Color(0xffffffff).withOpacity(0.2),
                offset: Offset(-4, -4),
                blurRadius: 4,
                spreadRadius: -1,
              ),
            ],
          ),

          child: Container(
            margin: const EdgeInsets.all(3), // gradient border look
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF222222),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}