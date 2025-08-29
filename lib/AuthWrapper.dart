import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'page1.dart';
import 'Accueil.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // ✅ Utilisateur connecté → aller à la Page1
        if (snapshot.hasData) {
          return const page1();
        }

        // ❌ Pas connecté → retour à l’accueil
        return const Accueil();
      },
    );
  }
}
