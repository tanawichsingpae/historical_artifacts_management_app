import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/historical_artifact.dart';
import '../providers/artifact_provider.dart';

class EditArtifactScreen extends StatefulWidget {
  final HistoricalArtifact artifact;
  const EditArtifactScreen({super.key, required this.artifact});

  @override
  State<EditArtifactScreen> createState() => _EditArtifactScreenState();
}

class _EditArtifactScreenState extends State<EditArtifactScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _name;
  late TextEditingController _origin;
  late TextEditingController _period;
  late TextEditingController _material;
  late TextEditingController _description;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.artifact.name);
    _origin = TextEditingController(text: widget.artifact.origin);
    _period = TextEditingController(text: widget.artifact.period);
    _material = TextEditingController(text: widget.artifact.material);
    _description = TextEditingController(text: widget.artifact.description);
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    final updated = widget.artifact.copyWith(
      name: _name.text,
      origin: _origin.text,
      period: _period.text,
      material: _material.text,
      description: _description.text,
    );
    await context.read<ArtifactProvider>().updateArtifact(updated);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แก้ไขโบราณวัตถุ'),
        backgroundColor: Colors.brown, // 👈 ขอบบนเป็นสีน้ำตาล
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'ชื่อ')),
              TextFormField(controller: _origin, decoration: const InputDecoration(labelText: 'แหล่งที่มา')),
              TextFormField(controller: _period, decoration: const InputDecoration(labelText: 'ยุคสมัย')),
              TextFormField(controller: _material, decoration: const InputDecoration(labelText: 'วัสดุ')),
              TextFormField(controller: _description, decoration: const InputDecoration(labelText: 'คำอธิบาย')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown, // 👈 สีพื้นหลังปุ่ม
                  foregroundColor: Colors.white, // 👈 สีข้อความในปุ่ม
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                child: const Text('บันทึกการแก้ไข'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
