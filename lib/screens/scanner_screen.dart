import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../services/history_service.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _handled = false;
  String? _result;

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handled) return;
    final value = capture.barcodes.isNotEmpty ? capture.barcodes.first.rawValue : null;
    if (value == null || value.isEmpty) return;
    _handled = true;
    setState(() => _result = value);
    await HistoryService.add('Dipindai', value);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Pindai QR', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Arahkan kamera ke QR Code yang ingin dipindai.'),
        const SizedBox(height: 20),
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: SizedBox(
            height: 330,
            child: MobileScanner(
              onDetect: _onDetect,
              errorBuilder: (context, error, child) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text('Kamera tidak dapat dibuka. Periksa izin kamera dan coba lagi.\n\n$error',
                      textAlign: TextAlign.center),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_result != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Hasil pemindaian', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                SelectableText(_result!),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () => setState(() { _result = null; _handled = false; }),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Pindai lagi'),
                ),
              ]),
            ),
          ),
      ],
    );
  }
}
