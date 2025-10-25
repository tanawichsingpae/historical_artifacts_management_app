import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/historical_artifact.dart';
import '../providers/artifact_provider.dart';
import 'edit_artifact_screen.dart';

class ArtifactDetailScreen extends StatelessWidget {
  final HistoricalArtifact artifact;

  const ArtifactDetailScreen({super.key, required this.artifact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(artifact.name),
        backgroundColor: Colors.brown,
      ),
      backgroundColor: Colors.brown[50],
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ชื่อโบราณวัตถุ: ${artifact.name}', style: const TextStyle(fontSize: 18)),
            Text('แหล่งที่มา: ${artifact.origin}', style: const TextStyle(fontSize: 16)),
            Text('ยุคสมัย: ${artifact.period}', style: const TextStyle(fontSize: 16)),
            Text('วัสดุ: ${artifact.material}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            const Text(
              'คำอธิบาย:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(artifact.description),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.edit, color: Colors.white),
                  label: const Text('แก้ไข', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange[700],
                    foregroundColor: Colors.white, // สีข้อความและไอคอนเมื่อ hover หรือกด
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditArtifactScreen(artifact: artifact),
                      ),
                    );
                  },
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.delete, color: Colors.white),
                  label: const Text('ลบ', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () async {
                    await context.read<ArtifactProvider>().deleteArtifact(artifact.id!);
                    if (context.mounted) Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
