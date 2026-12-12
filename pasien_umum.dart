import 'pasien.dart';
import 'billing_medis.dart';

class PasienUmum extends Pasien with BillingMedis {
  double? _biayaobat;

  get getbiayaobat {
    return _biayaobat;
  }

  set setbiayaobat(inputobat) {
    _biayaobat = inputobat;
  }

  PasienUmum({
    super.norekammedis,
    super.namapasien,
    super.tarifkamarperhari,
    super.lamarawat,
    double? biayaobat,
  }) {
    _biayaobat = biayaobat;
  }

  @override
  void cetakpasien() {
    var totalestimasi = hitungtotaltagihan(tarifkamarperhari ?? 0, lamarawat ?? 0, 1, false);
    print("No RM : $norekammedis || Nama : $namapasien [Pasien Umum] || Tarif Kamar/Hari : $tarifkamarperhari || Lama Rawat : $lamarawat Hari || Biaya Obat : $getbiayaobat || Estimasi Total Tagihan : $totalestimasi");
  }
}