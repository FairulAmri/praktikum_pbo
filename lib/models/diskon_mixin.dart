import 'produk_makanan.dart';

mixin BisaDiskon {
  double terapkanDiskon(double harga, double persenDiskon) =>
      harga - (harga*persenDiskon/100);
}

//eksten satu induk + with kemampuan tambahan digabung dalam 1 class
class ProdukPromo extends ProdukMakanan with BisaDiskon {
  double persenPromo;

  ProdukPromo(super.kode,super.nama,super.kategori,super.harga,super.stok, {required this.persenPromo});

  double get hargaPromo => terapkanDiskon(harga,persenPromo);
}