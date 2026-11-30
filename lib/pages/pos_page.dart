// Langkah 6 — Halaman Kasir
// Berisi total transaksi, daftar barang yang sudah dipindai, dan tombol pindai.
// Pencarian produk memakai firstOrNull: hasilnya null jika kode tidak ada di database.
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/product_model.dart';
import 'scanner_page.dart';

class POSPage extends StatefulWidget {
  const POSPage({super.key});

  @override
  State<POSPage> createState() => _POSPageState();
}

class _POSPageState extends State<POSPage> {
  // TODO(Tugas 1 - wajib): ganti List<Product> menjadi List<CartItem>.
  final List<Product> cart = [];
  final currency =
      NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  // TODO(Tugas 1 - wajib): total = jumlah subtotal setiap CartItem.
  double get totalTransaction => cart.fold(0, (sum, item) => sum + item.price);

  Future<void> _openScanner() async {
    final code = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const ScannerPage()),
    );
    if (code != null && mounted) _processCode(code);
  }

  void _processCode(String code) {
    final product = storeProducts.where((p) => p.code == code).firstOrNull;

    if (product == null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Produk Tidak Dikenal'),
          content: Text("Kode barang '$code' tidak ada di database."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    // TODO(Tugas 1 - wajib): Kuantitas (Qty).
    // Jika produk sudah ada di keranjang, JANGAN tambah baris baru,
    // tetapi tambah quantity CartItem-nya. Jika belum ada, tambahkan CartItem baru.
    // Petunjuk: cari dengan cart.where((item) => item.product.code == code).firstOrNull
    setState(() => cart.add(product));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Berhasil menambah: ${product.name}')),
    );
  }

  // TODO(Tugas 2 - wajib): Tombol bayar.
  // Buat method _pay() yang menampilkan dialog konfirmasi:
  //   "Total belanja Rp XXX. Proses pembayaran?" dengan tombol "Batal" dan "Ya".
  // Jika "Ya": kosongkan keranjang (setState) dan tampilkan SnackBar "Transaksi Berhasil!".

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('KasirKita'),
        actions: [
          IconButton(
            tooltip: 'Kosongkan keranjang',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => setState(cart.clear),
          ),
        ],
      ),
      body: Column(
        children: [
          // Total harga
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: colors.primary,
            child: Column(
              children: [
                Text('Total Transaksi',
                    style: TextStyle(color: colors.onPrimary)),
                Text(
                  currency.format(totalTransaction),
                  style: TextStyle(
                      color: colors.onPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          // Daftar keranjang
          Expanded(
            child: cart.isEmpty
                ? const Center(child: Text('Keranjang kosong. Scan produk!'))
                : ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index];
                      // TODO(Tugas 3 - wajib): Hapus per item.
                      // Bungkus ListTile dengan Dismissible (key: ValueKey(kode produk))
                      // agar item bisa digeser untuk dihapus (onDismissed -> hapus dari cart).
                      return ListTile(
                        leading: const Icon(Icons.shopping_bag),
                        // TODO(Tugas 1 - wajib): tampilkan "2x Roti Coklat" dan subtotal "Rp 24.000".
                        title: Text(item.name),
                        subtitle: Text(item.code),
                        trailing: Text(currency.format(item.price)),
                      );
                    },
                  ),
          ),
        ],
      ),
      // TODO(Tugas 2 - wajib): tombol besar "Bayar Sekarang" di bagian bawah layar.
      // Petunjuk: pakai properti bottomNavigationBar milik Scaffold (bukan di dalam Column),
      // agar SnackBar dan tombol Scan otomatis muncul di atasnya dan tidak menutupi tombol.
      //   bottomNavigationBar: SafeArea(child: Padding(padding: EdgeInsets.all(16),
      //     child: FilledButton(onPressed: cart.isEmpty ? null : _pay, ...)))
      // onPressed bernilai null -> tombol tidak aktif saat keranjang kosong.
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openScanner,
        icon: const Icon(Icons.qr_code_scanner),
        label: const Text('Scan Produk'),
      ),
    );
  }
}
