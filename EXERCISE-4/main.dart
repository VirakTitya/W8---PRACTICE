import 'package:flutter/material.dart';

import 'jokes.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(const FavoriteJokesApp());

class FavoriteJokesApp extends StatelessWidget {
  const FavoriteJokesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const JokesHome(),
    );
  }
}

class JokesHome extends StatefulWidget {
  const JokesHome({super.key});

  @override
  State<JokesHome> createState() => _JokesHomeState();
}

class _JokesHomeState extends State<JokesHome> {
  // The id of the current favorite joke (only one allowed). Null means none.
  int? _favoriteId;

  void _toggleFavorite(int id) {
    setState(() {
      if (_favoriteId == id) {
        _favoriteId = null; // un-favorite
      } else {
        _favoriteId = id; // set this as the only favorite
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text('Favorite Jokes'),
      ),
      body: ListView.builder(
        itemCount: sampleJokes.length,
        itemBuilder: (context, index) {
          final joke = sampleJokes[index];
          final isFavorite = _favoriteId == joke.id;
          return FavoriteCard(
            title: joke.title,
            description: joke.description,
            isFavorite: isFavorite,
            onFavoriteToggle: () => _toggleFavorite(joke.id),
          );
        },
      ),
    );
  }
}

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({
    super.key,
    required this.title,
    required this.description,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });

  final String title;
  final String description;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: appColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text(description),
              ],
            ),
          ),
          IconButton(
            onPressed: onFavoriteToggle,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}
