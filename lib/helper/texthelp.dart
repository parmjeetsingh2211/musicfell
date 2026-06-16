import 'package:flutter/material.dart';

class txthelp {
  static Text text(String text) => Text(
    text,
    style: TextStyle(fontFamily: "bit", fontSize: 15, color: Color(0xff999999)),
  );
  static Text textbig(String text) => Text(
    text,
    style: TextStyle(
      fontFamily: "bit",
      fontSize: 32,
      color: appcolor.textColor,
    ),
  );
  static Text textnormal(String text) => Text(
    maxLines: 1,
   
    text,
    style: TextStyle(
      fontFamily: "bit",
      fontSize: 25,
      color: appcolor.textColor,
    ),
  );

  static Text textBoldbig(String text) => Text(
    text,
    style: TextStyle(
      fontFamily: "bit",
      fontSize: 30,
      fontWeight: FontWeight.w700,
      color: appcolor.textColor,
    ),
  );


  static Text artistname(String txt)=>Text( 
    maxLines: 1,
    txt,style: TextStyle(
      
    
    fontSize: 17,color: Color(0xff424446),fontFamily: "bit"),);

    static Text olebig(String txt)=>Text( 
    maxLines: 1,
    txt,style: TextStyle(
      
    
    fontSize: 23,color: Color.fromARGB(255, 223, 222, 222),fontFamily: "ole"),);

    static Text oletxt2(String txt)=>Text( 
    maxLines: 1,
    txt,style: TextStyle(
      
    
    fontSize: 17,color: Color.fromARGB(255, 158, 162, 166),fontFamily: "ole"),);


}

class appcolor {
  static Color textColor = Color(0xff999999);

  static Color primary = Color(0xff2a2f35);
  static Color second = Color(0xfffb5d19);
 static Color orang=Color(0xffea520f);
  static Color orang2=Color(0xffde4119);
  static Color dar=Color(0xff1a1c1f);
  static Color dark=Color(0xff0e1213);
 

}

class mediaQurery{


  static double width(BuildContext context,int wid)=>MediaQuery.of(context).size.width;
  static double height(BuildContext context)=>MediaQuery.of(context).size.height;
}
