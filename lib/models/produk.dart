class Produk {
  final int? id;
  final String kodeProduk;
  final String namaProduk;
  final int harga;

  Produk({
    this.id,
    required this.kodeProduk,
    required this.namaProduk,
    required this.harga,
  });

  // Konversi dari JSON ke Objek Produk (Read)
  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      id: json['id'],
      kodeProduk: json['kode_produk'],
      namaProduk: json['nama_produk'],
      harga: json['harga'],
    );
  }

  // Konversi dari Objek Produk ke JSON (Create/Update)
  Map<String, dynamic> toJson() {
    return {
      'kode_produk': kodeProduk,
      'nama_produk': namaProduk,
      'harga': harga,
    };
  }
}
