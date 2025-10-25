// lib/screens/artifact_list_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/artifact_provider.dart';
import 'artifact_detail_screen.dart';
import 'add_artifact_screen.dart';

class ArtifactListScreen extends StatelessWidget {
  const ArtifactListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ArtifactProvider>();
    final artifacts = provider.artifacts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการโบราณวัตถุ'),
        backgroundColor: Colors.brown,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // กลับไปหน้า Home
            Navigator.pushReplacementNamed(context, '/home');
          },
        ),
      ),
      backgroundColor: Colors.brown[50],
      body: artifacts.isEmpty
          ? const Center(
              child: Text(
                'ยังไม่มีข้อมูลโบราณวัตถุ',
                style: TextStyle(color: Colors.brown),
              ),
            )
          : ListView.builder(
              itemCount: artifacts.length,
              itemBuilder: (context, i) {
                final art = artifacts[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 3,
                  child: ListTile(
                    leading: const Icon(Icons.museum, color: Colors.brown),
                    title: Text(art.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${art.origin} • ${art.period}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ArtifactDetailScreen(artifact: art),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.brown,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddArtifactScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
