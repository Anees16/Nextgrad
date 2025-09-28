import 'package:flutter/material.dart';

class FavoritesPage extends StatefulWidget {
  final List<Map<String, String>> favoriteColleges;

  const FavoritesPage({Key? key, required this.favoriteColleges}) : super(key: key);

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  late List<Map<String, String>> _favorites;

  @override
  void initState() {
    super.initState();
    _favorites = List.from(widget.favoriteColleges);
  }

  void _removeFromFavorites(int index) {
    setState(() {
      _favorites.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A40),
      appBar: AppBar(
        title: const Text(
          "Favorites",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A40),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _favorites.isEmpty
          ? const Center(
              child: Text(
                "No favorites added yet!",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final college = _favorites[index];
                return Card(
                  color: const Color(0xFF2C2C54),
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        college['image'] ?? 'assets/images/default_college.jpg',
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      college['name'] ?? 'Unknown College',
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      college['location'] ?? '',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => _removeFromFavorites(index),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
