import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/historical_artifact.dart';
import '../providers/artifact_provider.dart';

class AddArtifactScreen extends StatefulWidget {
  const AddArtifactScreen({super.key});

  @override
  State<AddArtifactScreen> createState() => _AddArtifactScreenState();
}

class _AddArtifactScreenState extends State<AddArtifactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _origin = TextEditingController();
  final _period = TextEditingController();
  final _material = TextEditingController();
  final _description = TextEditingController();

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    final artifact = HistoricalArtifact(
      name: _name.text,
      origin: _origin.text,
      period: _period.text,
      material: _material.text,
      description: _description.text,
    );
    await context.read<ArtifactProvider>().addArtifact(artifact);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มโบราณวัตถุ'),
        backgroundColor: Colors.brown, // 👈 ขอบบนเป็นสีน้ำตาล
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'ชื่อโบราณวัตถุ'),
                validator: (v) => v!.isEmpty ? 'กรุณากรอกชื่อ' : null,
              ),
              TextFormField(
                controller: _origin,
                decoration: const InputDecoration(labelText: 'แหล่งที่มา'),
              ),
              TextFormField(
                controller: _period,
                decoration: const InputDecoration(labelText: 'ยุคสมัย'),
              ),
              TextFormField(
                controller: _material,
                decoration: const InputDecoration(labelText: 'วัสดุ'),
              ),
              TextFormField(
                controller: _description,
                decoration: const InputDecoration(labelText: 'คำอธิบาย'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown, // 👈 สีพื้นหลังปุ่ม
                  foregroundColor: Colors.white, // 👈 สีข้อความในปุ่ม
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                child: const Text('บันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
