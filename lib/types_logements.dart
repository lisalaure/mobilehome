import 'package:flutter/material.dart';

class types_logements extends StatelessWidget {
  const types_logements({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
            'Types de logements',
            style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          ListTile(title: Text("Appartement")),
          ListTile(title: Text("Maison")),
          ListTile(title: Text("Villa")),
          ListTile(title: Text("Studio")),
          ListTile(title: Text("Terrain")),
        ],
      ),
    );
  }
}
