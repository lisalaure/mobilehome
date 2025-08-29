import 'package:flutter/material.dart';
import 'package:mobilehome/connexion.dart';
import 'package:mobilehome/inscription.dart';

class Accueil extends StatelessWidget {
  const Accueil({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // ✅ fond blanc
      appBar: AppBar(
        backgroundColor: Colors.green, // couleur de la barre supérieure
        title: const Text(
          "Accueil",
          style: TextStyle(color: Colors.white), // ✅ texte en blanc
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // --------- TEXTE DE BIENVENUE ---------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: const Text(
              "Bienvenue sur EMPIRE IMMO, votre application pour tout besoin immobilier",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.green, // ✅ texte en vert
                fontStyle: FontStyle.italic, // ✅ texte en italique
              ),
            ),
          ),

          // --------- LOGO ---------
          Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: Image.asset(
              "assets/EMPIRE IMMO.png",
              height: 220, // ✅ logo plus grand
            ),
          ),

          // --------- ROW AVEC LES 2 BOUTONS ---------
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Bouton Connexion
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const connexion()),
                  );
                },
                borderRadius: BorderRadius.circular(30),
                splashColor: Colors.white.withOpacity(0.3),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.green,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 35),
                  child: const Text(
                    "Connexion",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(width: 30),

              // Bouton Inscription
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const inscription()),
                  );
                },
                borderRadius: BorderRadius.circular(30),
                splashColor: Colors.white.withOpacity(0.3),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.green,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 35),
                  child: const Text(
                    "Inscription",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}




