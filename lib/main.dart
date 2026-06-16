import 'package:flutter/material.dart';
//import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:get/get.dart';

// import 'package:music/home.dart';
import 'package:music/pages/musicpage.dart';

void main()async {

    WidgetsFlutterBinding.ensureInitialized();

  /// Initialize the player.
  

 
 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Musicpage()
    );
  }
}

