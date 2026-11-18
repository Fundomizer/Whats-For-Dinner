import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:whatsfordinner/data/database/app_database.dart';
import 'package:whatsfordinner/routes/router.dart';

GetIt getIt = GetIt.instance;

/// Register whatever service that needs to be accessed from anywhere here
void setupLocator() {
  getIt.registerSingleton<AppDatabase>(AppDatabase());
}

void main() {
  setupLocator();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: AppRouter.router);
  }
}
