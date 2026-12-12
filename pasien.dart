class Pasien {
  String? norekammedis;
  String? namapasien;
  double? tarifkamarperhari;
  int? lamarawat;

  Pasien({
    this.norekammedis,
    this.namapasien,
    this.tarifkamarperhari,
    this.lamarawat,
  });

  void cetakpasien() {
    print("No RM : $norekammedis || Nama : $namapasien || Tarif Kamar/Hari : $tarifkamarperhari || Lama Rawat : $lamarawat Hari");
  }
}