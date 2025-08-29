import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mobilehome/types_logements.dart';
import 'AuthWrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // 🔥 Initialisation Firebase
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Empire IMMO',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const AuthWrapper(), // 🔑 redirection automatique
      routes: {
        "/types_logements": (context) => const types_logements(),
      },
    );
  }
}
