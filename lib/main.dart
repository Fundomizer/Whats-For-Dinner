import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:whatsfordinner/data/database/app_database.dart';
import 'package:whatsfordinner/routes/router.dart';
import 'package:whatsfordinner/services/image_services.dart';
import 'package:whatsfordinner/services/local_services.dart';
import 'package:whatsfordinner/services/online_recipes.dart';
import 'package:whatsfordinner/services/seeding_services.dart';
import 'package:whatsfordinner/style/theme.dart';

GetIt getIt = GetIt.instance;

/// Register whatever service that needs to be accessed from anywhere here
void setupLocator() {
  getIt.registerSingleton<SeedingServices>(SeedingServices());
  getIt.registerSingleton<AppDatabase>(AppDatabase());
  getIt.registerSingleton<LocalServices>(LocalServices());
  getIt.registerSingleton<MealDBService>(MealDBService());
  getIt.registerSingleton<ImageServices>(ImageServices());
}

void main() {
  setupLocator();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      theme: AppTheme.lightTheme,
    );
  }
}
