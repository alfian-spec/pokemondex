import 'package:flutter/material.dart';
import 'pokemon.dart';

const Map<String, Color> typeColors = {
  'Grass': Color(0xFF78C850), 'Poison': Color(0xFFA040A0),
  'Fire': Color(0xFFF08030), 'Flying': Color(0xFF98D8D8),
  'Water': Color(0xFF6890F0), 'Electric': Color(0xFFF8D030),
  'Ground': Color(0xFFE0C068), 'Rock': Color(0xFFB8A038),
  'Ghost': Color(0xFF705898), 'Dragon': Color(0xFF7038F8),
  'Dark': Color(0xFF705848), 'Fighting': Color(0xFFC03028),
  'Steel': Color(0xFFB8B8D0), 'Psychic': Color(0xFFF85888),
  'Ice': Color(0xFF98D8D8), 'Normal': Color(0xFFA8A878),
  'Fairy': Color(0xFFEE99AC), 'Bug': Color(0xFFA8B820),
};

Color getTypeColor(String type) => typeColors[type] ?? Colors.grey;

class CardPokemon extends StatelessWidget {
  final Pokemon pokemon;
  final VoidCallback onTap;

  const CardPokemon({super.key, required this.pokemon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final Color c1 = getTypeColor(pokemon.types.first);
    final Color c2 = pokemon.types.length > 1
        ? getTypeColor(pokemon.types[1])
        : c1.withOpacity(0.6);

    return GestureDetector(
      onTap: onTap,
      child: Hero(
        tag: 'pokemon-${pokemon.id}',
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [c1.withOpacity(0.85), c2.withOpacity(0.65)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: c1.withOpacity(0.35), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -12, bottom: -12,
                child: Opacity(
                  opacity: 0.12,
                  child: Container(
                    width: 90, height: 90,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 20)),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('#${pokemon.id.toString().padLeft(3, '0')}',
                        style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 10, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(pokemon.name,
                        style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 5),
                    Wrap(
                      spacing: 4, runSpacing: 4,
                      children: pokemon.types.map((t) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w600)),
                      )).toList(),
                    ),
                    const Spacer(),
                    Align(
                      alignment: Alignment.centerRight,
                      child: SizedBox(
                        width: 72, height: 72,
                        child: Image.asset(
                          pokemon.image,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Center(child: Text(pokemon.emoji, style: const TextStyle(fontSize: 48))),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}