import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pertemuan9/home_page.dart';
import 'package:pertemuan9/login_page.dart';
import 'firebase_options.dart';

void main() async {
  
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebash Authentikasi',
      debugShowCheckedModeBanner: false,
      home: Authentikasi(),
    );
  }
}

class Authentikasi extends StatelessWidget {
  const Authentikasi({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(), 
      builder: (context, snapshot){
        if(snapshot.hasData){
          //
          return HomePage();
        }
        //
        return LoginPage();
      }
    );
  }
}