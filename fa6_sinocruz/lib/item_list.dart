import 'package:flutter/material.dart';
import 'package:fa6_sinocruz/data/movies.dart';

class ItemList extends StatefulWidget {
  const ItemList({super.key});

  @override
  State<ItemList> createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
  void _logout() {
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie List'),
        actions: <Widget>[
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Scrollbar(
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          itemCount: movie.length,
          itemBuilder: (context, index) {
            final currentMovie = movie[index];

            return Dismissible(
              key: ValueKey(
                '${currentMovie.movieTitle}_${currentMovie.year}_$index',
              ),
              direction: DismissDirection.horizontal,
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              secondaryBackground: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (direction) {
                final removedTitle = currentMovie.movieTitle;

                setState(() {
                  movie.remove(currentMovie);
                });

                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$removedTitle removed')),
                );
              },
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(currentMovie.movieTitle),
                  subtitle: Text(
                    'Year: ${currentMovie.year} | Rating: ${currentMovie.ratings}',
                  ),
                  trailing: const Icon(Icons.movie),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
