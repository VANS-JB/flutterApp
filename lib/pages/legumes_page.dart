import 'package:flutter/material.dart';

class LegumesPage extends StatelessWidget {
  LegumesPage({super.key});
  final List<String> legumes = [
    "Tomate",
    "Carotte",
    "Chou",
    "Pomme de terre",
    "Oignon",
    "Poivron"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Liste des légumes")),
      body: ListView.builder(
        itemCount: legumes.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.eco, color: const Color.fromARGB(255, 21, 160, 79)),
            title: Text(legumes[index]),
          );
        },
      ),
    );
  }
}