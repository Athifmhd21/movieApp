import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movie_app/core/features/movies/viewmodel/movies_viewmodel.dart';
import 'package:movie_app/core/features/movies/view/details_view.dart';
import 'package:movie_app/core/features/movies/view/favorites.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final scroll = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieViewModel>().fetchMovies();
    });

    scroll.addListener(() {
      if (scroll.position.pixels > scroll.position.maxScrollExtent - 200) {
        context.read<MovieViewModel>().fetchMovies();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MovieViewModel>();
    final isSearching = vm.searchResults.isNotEmpty;
    final list = isSearching ? vm.searchResults : vm.movies;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
        ],
        title: const Text("Movie Explorer"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search movies...",
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) {
                context.read<MovieViewModel>().searchMovies(v);
              },
            ),
          ),
        ),
      ),

      body: RefreshIndicator(
        onRefresh: () => vm.fetchMovies(refresh: true),
        child: ListView.builder(
          controller: scroll,
          itemCount: list.length + 1,
          itemBuilder: (context, i) {
            // 🔴 LAST ITEM → loader
            if (i >= list.length) {
              return vm.loading
                  ? const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : const SizedBox();
            }

            // 🟢 NORMAL ITEMS
            final m = list[i];

            return ListTile(
              leading: SizedBox(
                width: 50,
                height: 75,
                child: m.poster.isEmpty
                    ? const Icon(Icons.image_not_supported)
                    : Image.network(
                        "https://image.tmdb.org/t/p/w500${m.poster}",
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.image_not_supported),
                      ),
              ),
              title: Text(m.title),
              subtitle: Text("Rating : ${m.rating.toStringAsFixed(1)}"),
            );
          },
        ),
      ),
    );
  }
}
