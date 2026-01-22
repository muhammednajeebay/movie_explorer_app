import 'package:flutter/material.dart';
import 'package:movie_explorer_app/presentation/controllers/search_controller.dart';
import 'package:provider/provider.dart';
import 'package:movie_explorer_app/core/theme/theme.dart';
import 'package:movie_explorer_app/presentation/controllers/home_controller.dart';
import 'package:movie_explorer_app/presentation/controllers/splash_controller.dart';
import 'package:movie_explorer_app/presentation/controllers/movie_details_controller.dart';
import 'package:movie_explorer_app/data/services/movie_service.dart';
import 'package:movie_explorer_app/presentation/views/pages/splash_screen.dart';
import 'package:movie_explorer_app/presentation/views/pages/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<MovieService>(create: (_) => MovieService()),
        ChangeNotifierProvider(create: (_) => SplashController()),
        ChangeNotifierProxyProvider<MovieService, HomeController>(
          create: (context) =>
              HomeController(movieService: context.read<MovieService>()),
          update: (_, service, controller) => controller!..movieService,
        ),
        ChangeNotifierProxyProvider<MovieService, SearchScreenController>(
          create: (context) => SearchScreenController(
            movieService: context.read<MovieService>(),
          ),
          update: (_, service, controller) => controller!..movieService,
        ),
        ChangeNotifierProxyProvider<MovieService, MovieDetailsController>(
          create: (context) => MovieDetailsController(
            movieService: context.read<MovieService>(),
          ),
          update: (_, service, controller) => controller!..movieService,
        ),
      ],
      child: MaterialApp(
        title: 'Movie Explorer',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/home': (context) => const HomeScreen(),
        },
      ),
    );
  }
}
