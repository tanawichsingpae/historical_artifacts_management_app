// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/artifact_provider.dart';
import 'screens/home_screen.dart';
import 'screens/artifact_list_screen.dart';
import 'screens/met_gallery_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ArtifactProvider(),
      child: const ArtifactApp(),
    ),
  );
}

class ArtifactApp extends StatelessWidget {
  const ArtifactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Historical Artifacts',
      theme: ThemeData(primarySwatch: Colors.brown),
      initialRoute: '/home',
      routes: {
        '/home': (context) => const HomeScreen(),
        '/artifactList': (context) => const ArtifactListScreen(),
        '/met': (context) => const MetGalleryScreen(),
      },
    );
  }
}
