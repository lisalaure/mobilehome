import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class page1 extends StatelessWidget {
  const page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Empire IMMO", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green,
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == "types") {
                Navigator.pushNamed(context, "/types_logements");
              } else if (value == "logout") {
                await FirebaseAuth.instance.signOut(); // 🔑 Déconnexion
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: "types", child: Text("Types de biens")),
              PopupMenuItem(value: "contact", child: Text("Contacter agence")),
              PopupMenuItem(value: "avis", child: Text("Avis et commentaires")),
              PopupMenuItem(value: "logout", child: Text("Déconnexion")),
            ],
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            // 🔍 Barre de recherche
            TextField(
              decoration: InputDecoration(
                hintText: "Rechercher un logement...",
                prefixIcon: const Icon(Icons.search, color: Colors.green),
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              "Trouvez votre bonheur chez nous",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.green,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // 🏠 Liste responsive
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 2;
                  if (constraints.maxWidth > 600) crossAxisCount = 4;
                  else if (constraints.maxWidth > 400) crossAxisCount = 3;

                  return GridView.builder(
                    itemCount: 12,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                              child: Image.asset(
                                "assets/logement${index + 1}.jpeg",
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Logement ${index + 1}",
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text("200 000 FCFA / mois", style: TextStyle(color: Colors.black54)),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
