import 'package:flutter/material.dart';
import '../services/history_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  Future<void> _refresh() async => setState(() {});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, String>>>(
      future: HistoryService.getAll(),
      builder: (context, snapshot) {
        final items = snapshot.data ?? [];
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('Riwayat', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text('Aktivitas QR tersimpan di perangkat ini.'),
            const SizedBox(height: 16),
            if (snapshot.connectionState == ConnectionState.waiting)
              const Center(child: CircularProgressIndicator())
            else if (items.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 70),
                child: Column(children: [
                  Icon(Icons.history, size: 54),
                  SizedBox(height: 12),
                  Text('Belum ada riwayat'),
                ]),
              )
            else ...[
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () async { await HistoryService.clear(); await _refresh(); },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Hapus semua'),
                ),
              ),
              ...items.map((item) => Card(
                child: ListTile(
                  leading: Icon(item['type'] == 'Dibuat' ? Icons.qr_code : Icons.qr_code_scanner),
                  title: Text(item['type'] ?? 'Aktivitas'),
                  subtitle: Text(item['value'] ?? '', maxLines: 2, overflow: TextOverflow.ellipsis),
                ),
              )),
            ],
          ],
        );
      },
    );
  }
}
