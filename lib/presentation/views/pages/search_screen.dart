import 'package:flutter/material.dart';
import 'package:movie_explorer_app/presentation/controllers/search_controller.dart';
import 'package:movie_explorer_app/presentation/views/pages/movie_details_screen.dart';
import 'package:movie_explorer_app/presentation/views/widgets/movie_card.dart';
import 'package:provider/provider.dart';
import 'package:movie_explorer_app/core/theme/theme.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.searchText});
  final String? searchText;

  @override
  State<SearchScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.searchText ?? 'Avengers';
    context.read<SearchScreenController>().searchMovies(_searchController.text);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Container(
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: TextField(
            controller: _searchController,
            onSubmitted: (value) {
              context.read<SearchScreenController>().searchMovies(value);
            },
            decoration: const InputDecoration(
              hintText: 'Search for movies...',
              hintStyle: TextStyle(color: AppColors.onSurface),
              prefixIcon: Icon(Icons.search, color: AppColors.onSurface),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            style: const TextStyle(color: AppColors.onBackground),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Consumer<SearchScreenController>(
            builder: (context, controller, child) {
              if (controller.movies.isEmpty) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Search Results',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.onBackground,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${controller.totalResults} found',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Expanded(
            child: Consumer<SearchScreenController>(
              builder: (context, controller, child) {
                if (controller.isLoading && controller.movies.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (controller.error.isNotEmpty && controller.movies.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 60,
                          color: AppColors.onSurface,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Oops! ${controller.error}',
                          style: const TextStyle(color: AppColors.onSurface),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () =>
                              controller.searchMovies(_searchController.text),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                          ),
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  );
                }

                if (controller.movies.isEmpty) {
                  return const Center(
                    child: Text(
                      'No movies found.',
                      style: TextStyle(color: AppColors.onSurface),
                    ),
                  );
                }

                return NotificationListener<ScrollNotification>(
                  onNotification: (ScrollNotification scrollInfo) {
                    if (scrollInfo.metrics.pixels ==
                        scrollInfo.metrics.maxScrollExtent) {
                      controller.loadMore();
                    }
                    return true;
                  },
                  child: GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount:
                        controller.movies.length + (controller.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == controller.movies.length) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          ),
                        );
                      }

                      final movie = controller.movies[index];
                      return MovieCard(
                        movie: movie,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MovieDetailsScreen(
                                imdbId: movie.imdbID,
                                posterUrl: movie.poster,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
