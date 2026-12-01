import 'package:intl/intl.dart';
import 'package:tugas_praktikum/models/exceptions.dart';
import 'models/models.dart';

void main() {
// Pertemuan 1
  /*String namaProduk = 'Sega Goreng';
  String kategori = 'Makan berat';
  double harga = 15000;
  int stok = 20;
  bool tersedia = stok > 0;

  print('Nama: $namaProduk');
  print('Kategori: $kategori');
  print('Harga: Rp$harga');
  print('Stok: $stok');
  print('Tersedia: $tersedia');*/


// Pertemuan 2
  /*final segaGoreng = Produk.restok('MKB001', 'Sega Goreng', 'Makan berat', 15000, 20);
  final esJeruk = Produk.baru('MNM001', 'Es Jeruk', 'Minuman Dingin', 8000);

  print('${segaGoreng.nama}: stok ${segaGoreng.stok}, tersedia ${segaGoreng.tersedia}');
  print('${esJeruk.nama}: stok ${esJeruk.stok}, tersedia: ${esJeruk.tersedia}');


// Pertemuan 3
  final segaGoreng = Produk.restok('MKB001', 'Sega Goreng', 'Makan berat', 15000, 20);

  print(segaGoreng.tampilkanInfo('Menu: '));
  segaGoreng.tambahStok(5,'Kiriman Pagi');
  segaGoreng.aturDiskon(persen: 10, alasan: 'Promo Weekend :D');
  print(segaGoreng.cetakStruk());*/

// Pertemuan 4
  /*final kategoriUnik = <String>{};
  kategoriUnik.add('Makan Berat');
  kategoriUnik.add('Minuman Dingin');
  kategoriUnik.add('Makan Berat');
  print(kategoriUnik);*/

// Pertemuan 5
  /*final p = Produk('MKB001','Sega Goreng', 'Makan Berat',15000,100);*/


//Pertemuan 7
/*  final List<Produk> katalog = [
    ProdukMakanan.restok('MKN001', 'Nasgoorrr', 15000, 10),
    ProdukMinuman.restok('MKN001', 'Es Jeruk Manis', 5000, 20),
  ];
//Loop sama, metod sama, tapi hasil beda per jenis produkkkk
  for (final produk in katalog) {
    print('${produk.nama}: pajak Rp${produk.hitungPajak()}');
  }

  final nasiGoreng = ProdukMakanan.restok('MKN001', 'Nasgoreng', 15000, 10); */


// Pertemuan 9 coi

/*  final rupiah = NumberFormat.currency(
    locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
  final nasi =  ProdukMakanan.restok('MKN001', 'Nasgor Goreng', 15000, 10);
  print('${nasi.nama}: ${rupiah.format(nasi.harga)}');
  print(rupiah.format(1250000));*/


// Pertemeuan 10 coiy (eror akeh kocak aplikasi wagu



  final produk = ProdukMakanan.restok('MKN001', 'Nasgor Goreng', 15000, 2);
  final keranjang = Keranjang()..tambah(produk, jumlah:5); // on purpose melebihi semtok

  try {
    final transaksi = keranjang.checkout();
    print('Chekot berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses cekot selesai diproses coi'); // selalu jalan entah berhasil/tidak
  }

  print(produk.catatan ?? 'Belum ada catatannyah');
}




