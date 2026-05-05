
class Pokemon {
  final String name;
  final String type;
  final String stats;
  final String description;
  final String role;
  final List<String> weakness;
  final List<String> partners;
  final String imagePath;

  Pokemon({
    required this.name,
    required this.type,
    required this.stats,
    required this.description,
    required this.role,
    required this.weakness,
    required this.partners,
    required this.imagePath,
  });
}
