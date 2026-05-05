class Pokemon {
  final int id;
  final String name;
  final String emoji;
  final List<String> types;
  final PokemonStats stats;
  final String ability;
  final List<String> weaknesses;
  final String evolution;
  final String description;
  final String role;
  final List<String> partners;
  final String image;

  const Pokemon({
    required this.id,
    required this.name,
    required this.emoji,
    required this.types,
    required this.stats,
    required this.ability,
    required this.weaknesses,
    required this.evolution,
    required this.description,
    required this.role,
    required this.partners,
    required this.image,
  });
}

class PokemonStats {
  final int hp;
  final int attack;
  final int defense;
  final int spAtk;
  final int spDef;
  final int speed;

  const PokemonStats({
    this.hp = 0,
    this.attack = 0,
    this.defense = 0,
    this.spAtk = 0,
    this.spDef = 0,
    this.speed = 0,
  });

  int get total => hp + attack + defense + spAtk + spDef + speed;
}