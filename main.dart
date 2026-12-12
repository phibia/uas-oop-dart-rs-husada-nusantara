import 'dart:io';

import 'pasien.dart';
import 'pasien_umum.dart';
import 'pasien_asuransi.dart';

void main(){
  List<Pasien> daftarbangsalA = [];
  List<Pasien> daftarbangsalB = [];
  List<Pasien> daftarbangsalC = [];
  List<Pasien> daftarbangsalD = [];
  var pin = 777;
  var sistemjalan = false;

  void menukeluar_selesai(){
    exit(0);
  }

  void menuutama(){
    print("=========================================");
    print("    RUMAH SAKIT HUSADA NUSANTARA         ");
    print("=========================================");
    print("1. Registrasi Pasien Rawat Inap");
    print("2. Lihat Kondisi Pasien & Audit Bangsal");
    print("3. Kalkulator Simulasi Billing Medis");
    print("4. Pemulangan / Hapus Data Pasien");
    print("5. Keluar");
    print("=========================================");
    stdout.write("Pilih Opsi Menu Di Atas (1/2/3/4/5) = ");
    int pilihopsi = int.parse(stdin.readLineSync()!);

    switch(pilihopsi){
      case 1 :
        print("=========================================");
        print("     MENU REGISTRASI PASIEN RAWAT INAP   ");
        print("=========================================");
        print("1. Registrasi Pasien di Bangsal A");
        print("2. Registrasi Pasien di Bangsal B");
        print("3. Registrasi Pasien di Bangsal C");
        print("4. Registrasi Pasien di Bangsal D");
        print("=========================================");
        stdout.write("Pilih Bangsal (A/B/C/D) = ");
        var pilihbangsal = stdin.readLineSync()?.toUpperCase();

        if(pilihbangsal == 'A' || pilihbangsal == 'B' || pilihbangsal == 'C' || pilihbangsal == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Bangsal!!");
        }

        switch(pilihbangsal){
          case 'A' :
            print("Masukkan Nomor Rekam Medis = ");
            var masukrm = stdin.readLineSync();

            print("Masukkan Nama Pasien = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Kamar Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Masukkan Lama Rawat (Hari) = ");
            var masukhari = int.parse(stdin.readLineSync()!);

            print("Kategori Pasien (1. Pasien Umum / 2. Pasien Asuransi) = ");
            var kategoripasien = int.parse(stdin.readLineSync()!);

            if(kategoripasien == 1){
              print("Masukkan Biaya Obat = ");
              var inputObat = double.parse(stdin.readLineSync()!);
              daftarbangsalA.add(PasienUmum(norekammedis: masukrm, namapasien: masuknama,
              tarifkamarperhari: masuktarif, lamarawat: masukhari, biayaobat: inputObat));
            }else{
              print("Masukkan Nomor Kartu Asuransi = ");
              var inputKartu = stdin.readLineSync();
              daftarbangsalA.add(PasienAsuransi(norekammedis: masukrm, namapasien: masuknama,
              tarifkamarperhari: masuktarif, lamarawat: masukhari, nomorkartu: inputKartu));
            }

            print("Anda Sudah Memasukkan Data Pasien di Bangsal A");
            break;

          case 'B' :
            print("Masukkan Nomor Rekam Medis = ");
            var masukrm = stdin.readLineSync();

            print("Masukkan Nama Pasien = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Kamar Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Masukkan Lama Rawat (Hari) = ");
            var masukhari = int.parse(stdin.readLineSync()!);

            print("Kategori Pasien (1. Pasien Umum / 2. Pasien Asuransi) = ");
            var kategoripasien = int.parse(stdin.readLineSync()!);

            if(kategoripasien == 1){
              print("Masukkan Biaya Obat = ");
              var inputObat = double.parse(stdin.readLineSync()!);
              daftarbangsalB.add(PasienUmum(norekammedis: masukrm, namapasien: masuknama,
              tarifkamarperhari: masuktarif, lamarawat: masukhari, biayaobat: inputObat));
            }else{
              print("Masukkan Nomor Kartu Asuransi = ");
              var inputKartu = stdin.readLineSync();
              daftarbangsalB.add(PasienAsuransi(norekammedis: masukrm, namapasien: masuknama,
              tarifkamarperhari: masuktarif, lamarawat: masukhari, nomorkartu: inputKartu));
            }

            print("Anda Sudah Memasukkan Data Pasien di Bangsal B");
            break;

          case 'C' :
            print("Masukkan Nomor Rekam Medis = ");
            var masukrm = stdin.readLineSync();

            print("Masukkan Nama Pasien = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Kamar Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Masukkan Lama Rawat (Hari) = ");
            var masukhari = int.parse(stdin.readLineSync()!);

            print("Kategori Pasien (1. Pasien Umum / 2. Pasien Asuransi) = ");
            var kategoripasien = int.parse(stdin.readLineSync()!);

            if(kategoripasien == 1){
              print("Masukkan Biaya Obat = ");
              var inputObat = double.parse(stdin.readLineSync()!);
              daftarbangsalC.add(PasienUmum(norekammedis: masukrm, namapasien: masuknama,
              tarifkamarperhari: masuktarif, lamarawat: masukhari, biayaobat: inputObat));
            }else{
              print("Masukkan Nomor Kartu Asuransi = ");
              var inputKartu = stdin.readLineSync();
              daftarbangsalC.add(PasienAsuransi(norekammedis: masukrm, namapasien: masuknama,
              tarifkamarperhari: masuktarif, lamarawat: masukhari, nomorkartu: inputKartu));
            }

            print("Anda Sudah Memasukkan Data Pasien di Bangsal C");
            break;

          case 'D' :
            print("Masukkan Nomor Rekam Medis = ");
            var masukrm = stdin.readLineSync();

            print("Masukkan Nama Pasien = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Kamar Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Masukkan Lama Rawat (Hari) = ");
            var masukhari = int.parse(stdin.readLineSync()!);

            print("Kategori Pasien (1. Pasien Umum / 2. Pasien Asuransi) = ");
            var kategoripasien = int.parse(stdin.readLineSync()!);

            if(kategoripasien == 1){
              print("Masukkan Biaya Obat = ");
              var inputObat = double.parse(stdin.readLineSync()!);
              daftarbangsalD.add(PasienUmum(norekammedis: masukrm, namapasien: masuknama,
              tarifkamarperhari: masuktarif, lamarawat: masukhari, biayaobat: inputObat));
            }else{
              print("Masukkan Nomor Kartu Asuransi = ");
              var inputKartu = stdin.readLineSync();
              daftarbangsalD.add(PasienAsuransi(norekammedis: masukrm, namapasien: masuknama,
              tarifkamarperhari: masuktarif, lamarawat: masukhari, nomorkartu: inputKartu));
            }

            print("Anda Sudah Memasukkan Data Pasien di Bangsal D");
            break;
        }
        break;

      case 2:
        print("=========================================");
        print("    AUDIT PASIEN & PENDAPATAN BANGSAL    ");
        print("=========================================");
        print("1. Bangsal A");
        print("2. Bangsal B");
        print("3. Bangsal C");
        print("4. Bangsal D");
        print("Cek Bangsal yang Ingin Diaudit");
        print("=========================================");
        stdout.write("Pilih Bangsal (A/B/C/D) = ");
        var bangsalaudit = stdin.readLineSync()!.toUpperCase();

        if(bangsalaudit == 'A' || bangsalaudit == 'B' || bangsalaudit == 'C' || bangsalaudit == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Bangsal!!");
        }

        switch(bangsalaudit){
          case 'A':
            print("=========================================");
            print("         DAFTAR PASIEN BANGSAL-A         ");
            print("=========================================");

            if(daftarbangsalA.isEmpty){
              print("Data Pasien di Bangsal A Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftarbangsalA.length; i++){
                stdout.write("${i + 1}. ");
                daftarbangsalA[i].cetakpasien();
                totalpendapatan = totalpendapatan + ((daftarbangsalA[i].tarifkamarperhari ?? 0) * (daftarbangsalA[i].lamarawat ?? 0));
              }
              print("Total Pendapatan Kamar Bangsal A = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'B':
            print("=========================================");
            print("         DAFTAR PASIEN BANGSAL-B         ");
            print("=========================================");

            if(daftarbangsalB.isEmpty){
              print("Data Pasien di Bangsal B Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftarbangsalB.length; i++){
                stdout.write("${i + 1}. ");
                daftarbangsalB[i].cetakpasien();
                totalpendapatan = totalpendapatan + ((daftarbangsalB[i].tarifkamarperhari ?? 0) * (daftarbangsalB[i].lamarawat ?? 0));
              }
              print("Total Pendapatan Kamar Bangsal B = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'C':
            print("=========================================");
            print("         DAFTAR PASIEN BANGSAL-C         ");
            print("=========================================");

            if(daftarbangsalC.isEmpty){
              print("Data Pasien di Bangsal C Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftarbangsalC.length; i++){
                stdout.write("${i + 1}. ");
                daftarbangsalC[i].cetakpasien();
                totalpendapatan = totalpendapatan + ((daftarbangsalC[i].tarifkamarperhari ?? 0) * (daftarbangsalC[i].lamarawat ?? 0));
              }
              print("Total Pendapatan Kamar Bangsal C = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'D':
            print("=========================================");
            print("         DAFTAR PASIEN BANGSAL-D         ");
            print("=========================================");

            if(daftarbangsalD.isEmpty){
              print("Data Pasien di Bangsal D Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftarbangsalD.length; i++){
                stdout.write("${i + 1}. ");
                daftarbangsalD[i].cetakpasien();
                totalpendapatan = totalpendapatan + ((daftarbangsalD[i].tarifkamarperhari ?? 0) * (daftarbangsalD[i].lamarawat ?? 0));
              }
              print("Total Pendapatan Kamar Bangsal D = $totalpendapatan");
            }
            print("=========================================");
            break;
        }
        break;

      case 3:
        print("=========================================");
        print("    KALKULATOR SIMULASI BILLING MEDIS    ");
        print("=========================================");
        print("1. Simulasi Billing Pasien Umum");
        print("2. Simulasi Billing Pasien Asuransi");
        print("=========================================");
        stdout.write("Pilih Kategori Pasien (1/2) = ");
        var pilihkategori = int.parse(stdin.readLineSync()!);

        print("Masukkan Tarif Kamar Per Hari = ");
        var masuktarif = double.parse(stdin.readLineSync()!);

        print("Masukkan Lama Rawat (Hari) = ");
        var masukhari = int.parse(stdin.readLineSync()!);

        print("Masukkan Jumlah Tindakan Medis = ");
        var masuktindakan = int.parse(stdin.readLineSync()!);

        if(pilihkategori == 1){
          var umum = PasienUmum();
          var totaltagihan = umum.hitungtotaltagihan(masuktarif, masukhari, masuktindakan, false);
          print("Total Tagihan Pasien Umum = $totaltagihan");
        }else{
          var asuransi = PasienAsuransi();
          var totaltagihan = asuransi.hitungtotaltagihan(masuktarif, masukhari, masuktindakan, true);
          print("Total Tagihan Pasien Asuransi = $totaltagihan");
        }
        print("=========================================");
        break;

      case 4:
        print("=========================================");
        print("     MENU PEMULANGAN / HAPUS PASIEN      ");
        print("=========================================");
        print("1. Bangsal A");
        print("2. Bangsal B");
        print("3. Bangsal C");
        print("4. Bangsal D");
        print("=========================================");
        stdout.write("Pilih Bangsal (A/B/C/D) = ");
        var bangsalhapus = stdin.readLineSync()!.toUpperCase();

        if(bangsalhapus == 'A' || bangsalhapus == 'B' || bangsalhapus == 'C' || bangsalhapus == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Bangsal!!");
        }

        switch(bangsalhapus){
          case 'A':
            if(daftarbangsalA.isEmpty){
              print("Data Pasien di Bangsal A Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarbangsalA.length; i++){
                stdout.write("${i + 1}. ");
                daftarbangsalA[i].cetakpasien();
              }
              stdout.write("Masukkan Nomor Rekam Medis yang Dipulangkan = ");
              var rmhapus = stdin.readLineSync();

              bool ada = daftarbangsalA.any((element) => element.norekammedis == rmhapus);
              if(ada){
                daftarbangsalA.removeWhere((element) => element.norekammedis == rmhapus);
                print("Data Pasien Berhasil Dihapus dari Bangsal A!");
              }else{
                print("Nomor Rekam Medis Tidak Ditemukan!");
              }
            }
            break;

          case 'B':
            if(daftarbangsalB.isEmpty){
              print("Data Pasien di Bangsal B Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarbangsalB.length; i++){
                stdout.write("${i + 1}. ");
                daftarbangsalB[i].cetakpasien();
              }
              stdout.write("Masukkan Nomor Rekam Medis yang Dipulangkan = ");
              var rmhapus = stdin.readLineSync();

              bool ada = daftarbangsalB.any((element) => element.norekammedis == rmhapus);
              if(ada){
                daftarbangsalB.removeWhere((element) => element.norekammedis == rmhapus);
                print("Data Pasien Berhasil Dihapus dari Bangsal B!");
              }else{
                print("Nomor Rekam Medis Tidak Ditemukan!");
              }
            }
            break;

          case 'C':
            if(daftarbangsalC.isEmpty){
              print("Data Pasien di Bangsal C Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarbangsalC.length; i++){
                stdout.write("${i + 1}. ");
                daftarbangsalC[i].cetakpasien();
              }
              stdout.write("Masukkan Nomor Rekam Medis yang Dipulangkan = ");
              var rmhapus = stdin.readLineSync();

              bool ada = daftarbangsalC.any((element) => element.norekammedis == rmhapus);
              if(ada){
                daftarbangsalC.removeWhere((element) => element.norekammedis == rmhapus);
                print("Data Pasien Berhasil Dihapus dari Bangsal C!");
              }else{
                print("Nomor Rekam Medis Tidak Ditemukan!");
              }
            }
            break;

          case 'D':
            if(daftarbangsalD.isEmpty){
              print("Data Pasien di Bangsal D Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarbangsalD.length; i++){
                stdout.write("${i + 1}. ");
                daftarbangsalD[i].cetakpasien();
              }
              stdout.write("Masukkan Nomor Rekam Medis yang Dipulangkan = ");
              var rmhapus = stdin.readLineSync();

              bool ada = daftarbangsalD.any((element) => element.norekammedis == rmhapus);
              if(ada){
                daftarbangsalD.removeWhere((element) => element.norekammedis == rmhapus);
                print("Data Pasien Berhasil Dihapus dari Bangsal D!");
              }else{
                print("Nomor Rekam Medis Tidak Ditemukan!");
              }
            }
            break;
        }
        break;

      case 5:
        menukeluar_selesai();
        break;
    }
  }

  void menumasukpin(){
    print("=============================");
    print("        MASUK PIN ANDA       ");
    print("=============================");
    stdout.write("Masukkan PIN Anda (Angka) = ");
    var masukpinn = int.parse(stdin.readLineSync()!);

    if(masukpinn == pin){
      print("Selamat Anda Berhasil Memasukkan PIN yang Benar!!!");
      sistemjalan = true;
    }else{
      print("PIN Salah! Mohon untuk Mencoba Lagi");
    }
  }

  while(sistemjalan == false){
    menumasukpin();
  }

  while(sistemjalan == true){
    menuutama();
  }
}