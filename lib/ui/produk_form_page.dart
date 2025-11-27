import 'package:flutter/material.dart';
import '../models/produk.dart';
import '../services/api_service.dart';

class ProdukFormPage extends StatefulWidget {
  final Produk? produk; 
  const ProdukFormPage({super.key, this.produk});

  @override
  State<ProdukFormPage> createState() => _ProdukFormPageState();
}

class _ProdukFormPageState extends State<ProdukFormPage> {
  final _apiService = ApiService();
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  bool _isEdit = false;

  @override
  void initState() {
    super.initState();
    if (widget.produk != null) {
      _isEdit = true;
      _kodeController.text = widget.produk!.kodeProduk;
      _namaController.text = widget.produk!.namaProduk;
      _hargaController.text = widget.produk!.harga.toString();
    }
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _hargaController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final produk = Produk(
      id: _isEdit ? widget.produk!.id : null,
      kodeProduk: _kodeController.text,
      namaProduk: _namaController.text,
      harga: int.parse(_hargaController.text),
    );

    // Kirim ke API
    final response = _isEdit
        ? await _apiService.updateProduk(widget.produk!.id.toString(), produk)
        : await _apiService.createProduk(produk);

    if (!mounted) return;

    if (response.status) {
      Navigator.pop(context, true); // kembali + refresh list
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal: ${response.data}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit Produk' : 'Tambah Produk')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _kodeController, decoration: const InputDecoration(labelText: 'Kode')),
            TextField(controller: _namaController, decoration: const InputDecoration(labelText: 'Nama')),
            TextField(
              controller: _hargaController,
              decoration: const InputDecoration(labelText: 'Harga'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text('Simpan')),
          ],
        ),
      ),
    );
  }
}
