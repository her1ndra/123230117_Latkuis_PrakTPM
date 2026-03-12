import 'package:flutter/material.dart';

class OrderPage extends StatefulWidget {
  final String namaMenu;
  final int hargaMenu;
  final String imagePath;

  const OrderPage({
    super.key,
    required this.namaMenu,
    required this.hargaMenu,
    required this.imagePath,
  });

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final _jumlahController = TextEditingController();
  int _totalHarga = 0;

  void _hitungTotal() {
    final jumlah = int.tryParse(_jumlahController.text.trim()) ?? 0;
    setState(() {
      _totalHarga = jumlah > 0 ? jumlah * widget.hargaMenu : 0;
    });
  }

  String _formatPrice(int price) {
    return 'Rp ${price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
  }

  @override
  void dispose() {
    _jumlahController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F5),
      appBar: AppBar(
        title: const Text(
          'Detail Order',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFF6B35),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Gambar makanan
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                widget.imagePath,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // Nama & harga
            Text(
              widget.namaMenu,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Harga: ${_formatPrice(widget.hargaMenu)}',
              style: const TextStyle(
                color: Color(0xFFFF6B35),
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 20),

            // Input jumlah
            TextField(
              controller: _jumlahController,
              keyboardType: TextInputType.number,
              onChanged: (_) => _hitungTotal(),
              decoration: InputDecoration(
                labelText: 'Masukkan Jumlah',
                prefixIcon: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Color(0xFFFF6B35),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFFF6B35),
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Tombol Submit
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  final jumlah =
                      int.tryParse(_jumlahController.text.trim()) ?? 0;
                  if (jumlah <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: Colors.red,
                        content: Text(
                          'Masukkan jumlah pesanan terlebih dahulu!',
                        ),
                      ),
                    );
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green,
                      content: Text(
                        '${widget.namaMenu} $jumlah Porsi Berhasil Dipesan!',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B35),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Pesan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Total Harga
            Text(
              'Total Harga: ${_formatPrice(_totalHarga)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
