import 'package:flutter/material.dart';
import 'pokemon.dart';

class DetailScreen extends StatelessWidget {
  final Pokemon pokemon;

  const DetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pokemon.name),
      ),
      body: SingleChildScrollView(
  padding: const EdgeInsets.all(20),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Center(
        child: Image.asset(
          pokemon.image,
          height: 180,
        ),
      ),
      const SizedBox(height: 20),

      Text(
        pokemon.name,
        style: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),

      Text("ID: #${pokemon.id}"),
      Text("Type: ${pokemon.types.join(', ')}"),
      Text("Ability: ${pokemon.ability}"),
      Text("Weakness: ${pokemon.weaknesses.join(', ')}"),
      Text("Evolution: ${pokemon.evolution}"),
      Text("Role: ${pokemon.role}"),

      const SizedBox(height: 15),

      Text(pokemon.description),

      const SizedBox(height: 15),

      Text("HP: ${pokemon.stats.hp}"),
      Text("Attack: ${pokemon.stats.attack}"),
      Text("Defense: ${pokemon.stats.defense}"),
      Text("Speed: ${pokemon.stats.speed}"),
    ],
  ),
),
    );
  }
}