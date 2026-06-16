import 'package:flutter/material.dart';
import 'package:music/pages/widget/next.dart';
import 'package:music/pages/widget/play.dart';
import 'package:music/pages/widget/previes.dart';

class Buttonshead extends StatelessWidget {
  const Buttonshead({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [previosButton(), playButton(), nextbutton()],
          );
  }
}