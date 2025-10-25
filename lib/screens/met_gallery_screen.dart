import 'package:flutter/material.dart';
import '../services/met_api_service.dart';

class MetGalleryScreen extends StatefulWidget {
  const MetGalleryScreen({super.key});

  @override
  State<MetGalleryScreen> createState() => _MetGalleryScreenState();
}

class _MetGalleryScreenState extends State<MetGalleryScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  List<Map<String, dynamic>> _results = [];
  bool _loading = false;

  Future<void> _search() async {
    setState(() {
      _loading = true;
      _results = [];
    });

    try {
      final ids = await MetApiService.searchObjects(_searchCtrl.text);
      for (final id in ids) {
        final detail = await MetApiService.fetchObjectDetail(id);
        _results.add(detail);
      }
    } catch (e) {
      debugPrint('Error fetching data: $e');
    }

    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MET Museum Collection'),
        backgroundColor: Colors.brown,
      ),
      backgroundColor: Colors.brown[50],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: 'ค้นหาชิ้นงาน เช่น Buddha, Egypt, Painting...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _search,
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (_loading)
              const Center(child: CircularProgressIndicator())
            else if (_results.isEmpty)
              const Expanded(
                  child: Center(child: Text('ยังไม่มีข้อมูลที่ค้นหา')))
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _results.length,
                  itemBuilder: (context, i) {
                    final art = _results[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: art['primaryImageSmall'] != null &&
                                art['primaryImageSmall'].toString().isNotEmpty
                            ? Image.network(
                                art['primaryImageSmall'],
                                width: 60,
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.image_not_supported),
                        title: Text(
                          art['title'] ?? 'Untitled',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                            '${art['artistDisplayName'] ?? 'Unknown Artist'}\n${art['objectDate'] ?? ''}'),
                        isThreeLine: true,
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
