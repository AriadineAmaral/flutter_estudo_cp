import 'package:flutter/material.dart';
import 'package:linguagens/model/linguagem.dart';

class DetailScreen extends StatelessWidget {
  final Linguagem linguagem;

  const DetailScreen({super.key, required this.linguagem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(linguagem.name)),
      body: Padding(
        padding: const EdgeInsets.only(right: 24, left: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo centralizado
            Center(
              child: Image.asset(
                linguagem.logo,
                width: 120,
                height: 120,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 15),
            // Nome da linguagem
            Text(
              linguagem.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            // Descrição
            Text(
              linguagem.description,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
