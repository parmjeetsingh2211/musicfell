import 'package:flutter/material.dart';

class Songicons extends StatelessWidget {

  final Widget child;
  const Songicons({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
            child: Container(
              height: 267,
              width: 267,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentGeometry.topLeft,
                  end: AlignmentGeometry.bottomRight,
                  colors: [Color(0xff41464b), Color(0xff1a1c1f)],
                ),
                shape: BoxShape.circle,
              ),
      
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xff0e1213),
                    shape: BoxShape.circle,
                  ),
                  child: Transform.scale( scale: 1.5,
                    child: child),
                ),
              ),
            ),
          );
  }
}