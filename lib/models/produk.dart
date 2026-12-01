import 'exceptions.dart';

abstract class Produk{
  final String kode;
  String nama;
  String kategori;
  double _harga;
  int _stok;
  bool tersedia;


  //Konstruktor utama. 'Tersedia' dihitung otomatis oleh setok lewat init list (setelah tanda :) bukan di body
  Produk(this.kode,this.nama,this.kategori,this._harga,this._stok): tersedia = _stok > 0;
  //Named konstruktor: untuk produk baru yang stokna belumdiisi (stok = 0).
  Produk.baru(String kode, String nama, String kategori, double harga) : this(kode,nama,kategori,harga,0);
//Named konstruktor: untuk produk  yang langsung didaftarkan pada stok awal.
  Produk.restok(String kode, String nama, String kategori, double harga, int stokAwal) : this(kode,nama,kategori,harga,stokAwal);

  //Getter, cara baca harga dari luar class
  double get harga => _harga;

  //Setter, cara ubah harga dari luar class, sekaligus tempat validasi
  set harga(double nilai) {
    if (nilai < 0) throw ArgumentError('Harga tidak boleh minus!!!!');
    _harga = nilai;
  }
  int get stok => _stok;
  String tampilkanInfo(String prefix) => '$prefix$nama - Rp${harga.toStringAsFixed(0)}';
  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah;
    tersedia = _stok > 0;
    waktuRestokTerakhir = DateTime.now();
    if (catatan != null) this.catatan = catatan;
  }
  void kurangiStok(int jumlah) {
    if (jumlah > _stok) {
      throw StokTidakCukupException('Stok $nama tidak cukup (tersedia: $_stok, diminta:  $jumlah)',);
    }
    _stok -= jumlah;
    tersedia = _stok > 0;
  }



  void aturDiskon({required double persen, String? alasan}) {
    final potongan = harga*persen/100;
    harga -= potongan;
    print('Diskon $persen% diterapkan${alasan != null ?'($alasan)': ''}');
  }

  String cetakStruk({bool includeDiskon = false}) {
    final buffer = StringBuffer()
      ..writeln('$nama ($kategori')
      ..writeln('Harga: Rp${harga.toStringAsFixed(0)}')
      ..writeln(('Stok tersisa: $_stok'));
    return buffer.toString();
  }
  // Tidak ada isi/body, setiap subclass wajib sedia impelemntasi sendiri
  double hitungPajak();

  String? catatan; // Tidak semua produk bercatatan
  DateTime? waktuRestokTerakhir; // null sampai produk terrestok
}



/*
class Kotak<T> {
  final T isi;
  Kotak(this.isi);

  void tampilkan() => print('Isi kotak: $isi (tipe: $T)');
}

void main() {
  final kotakProduk =  Kotak<Produk>(Produk.baru('Cakwe', 'Makan Ringan', 2000, '30'));
  final kotakAngka = Kotak<int>(42);

  kotakProduk.tampilkan();
  kotakAngka.tampilkan();
}*/


