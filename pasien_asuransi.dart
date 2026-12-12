import 'pasien.dart';
import 'billing_medis.dart';

class PasienAsuransi extends Pasien with BillingMedis {
  String? _nomorkartu;

  get getnomorkartu {
    return _nomorkartu;
  }

  set setnomorkartu(inputkartu) {
    _nomorkartu = inputkartu;
  }

  PasienAsuransi({
    super.norekammedis,
    super.namapasien,
    super.tarifkamarperhari,
    super.lamarawat,
    String? nomorkartu,
  }) {
    _nomorkartu = nomorkartu;
  }

  @override
  void cetakpasien() {
    var totalestimasi = hitungtotaltagihan(tarifkamarperhari ?? 0, lamarawat ?? 0, 1, true);
    print("No RM : $norekammedis || Nama : $namapasien [Pasien Asuransi] || Tarif Kamar/Hari : $tarifkamarperhari || Lama Rawat : $lamarawat Hari || No Kartu : $getnomorkartu || Estimasi Total Tagihan : $totalestimasi");
  }
}