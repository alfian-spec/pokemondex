import 'package:flutter/material.dart';
import 'card.dart';
import 'pokemon.dart';
import 'data/pokemon_data.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _selectedType = 'All';

  List<String> get allTypes {
    final types = <String>{'All'};
    for (final p in pokemonList) types.addAll(p.types);
    return types.toList();
  }

  List<Pokemon> get filtered {
  return pokemonList.where((p) {
    final matchName =
        p.name.toLowerCase().contains(_query.toLowerCase());

    final matchType =
        _selectedType == 'All' ||
        p.types.contains(_selectedType);

    return matchName && matchType;
  }).toList();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            _searchBar(),
            _typeFilter(),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Text('${filtered.length} Pokémon',
                  style: const TextStyle(color: Color(0xFF9A9AB0), fontSize: 12)),
            ),
            Expanded(child: _grid()),
          ],
        ),
      ),
    );
  }

  Widget _header() => Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        child: Image.asset(
          'assets/images/pokemon-seeklogo.png',
          width: 120,
          errorBuilder: (_, __, ___) => const Text('Pokédex',
              style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
        ),
      );

  Widget _searchBar() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF16213E),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF2A2A4A)),
          ),
          child: TextField(
            controller: _searchController,
            style: const TextStyle(color: Colors.white),
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Cari Pokémon...',
              hintStyle: const TextStyle(color: Color(0xFF9A9AB0)),
              prefixIcon: const Icon(Icons.search, color: Color(0xFF9A9AB0)),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, color: Color(0xFF9A9AB0)),
                      onPressed: () { _searchController.clear(); setState(() => _query = ''); })
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
      );

  Widget _typeFilter() => SizedBox(
        height: 40,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: allTypes.length,
          itemBuilder: (_, i) {
            final type = allTypes[i];
            final isSelected = _selectedType == type;
            final color = type == 'All' ? const Color(0xFF6C63FF) : getTypeColor(type);
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () => setState(() => _selectedType = type),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: isSelected ? color : color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: isSelected ? color : color.withOpacity(0.4), width: 1.5),
                  ),
                  child: Text(type,
                      style: TextStyle(
                          color: isSelected ? Colors.white : color,
                          fontWeight: FontWeight.w600, fontSize: 12)),
                ),
              ),
            );
          },
        ),
      );

  Widget _grid() {
    if (filtered.isEmpty) {
      return const Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('😕', style: TextStyle(fontSize: 44)),
          SizedBox(height: 10),
          Text('Pokémon tidak ditemukan', style: TextStyle(color: Color(0xFF9A9AB0), fontSize: 15)),
        ]),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, childAspectRatio: 0.85, crossAxisSpacing: 12, mainAxisSpacing: 12,
      ),
      itemCount: filtered.length,
      itemBuilder: (context, i) => CardPokemon(
        pokemon: filtered[i],
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => DetailScreen(pokemon: filtered[i]))),
      ),
    );
  }
}