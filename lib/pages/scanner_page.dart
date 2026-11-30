// Langkah 5 — Halaman Pemindai
// Dibuat terpisah agar MobileScannerController bisa di-dispose dengan benar.
// Setelah satu kode terbaca, halaman ditutup dan mengembalikan isi kode ke
// halaman kasir. Variabel _handled mencegah kode yang sama diproses dua kali.
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  bool _handled = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled) return;
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value != null) {
        _handled = true;
        Navigator.pop(context, value); // kirim hasil ke halaman sebelumnya
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan QR Produk'),
        // TODO(Nilai tambahan): tombol senter di sini, memanggil _controller.toggleTorch()
      ),
      body: MobileScanner(
        controller: _controller,
        onDetect: _onDetect,
      ),
    );
  }
}
