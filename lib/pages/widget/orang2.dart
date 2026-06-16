//import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:music/helper/texthelp.dart';

class Orang2 extends StatelessWidget {

   VoidCallback? fun;
   Orang2({super.key, required this.fun});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70, // extra space for shadow
      width: 70,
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
               Color(0xfff98b5f),
               Color(0xffb11e08)
               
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
            decoration:  BoxDecoration(
              gradient: LinearGradient(colors: [
                 appcolor.orang,
               appcolor.orang2

              ]),
              shape: BoxShape.circle,
             // color: Color(0xFF222222),
            ),
            child: InkWell
            ( onTap: fun,
              child: Icon(Icons.play_arrow_outlined)),
          ),
        ),
      ),
    );;
  }
}