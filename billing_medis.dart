mixin BillingMedis {
  double hitungtotaltagihan(double tarifkamar, int hari, int jumlahtindakan, bool pakaiasuransi) {
    double total = tarifkamar * hari;

    if (jumlahtindakan > 0) {
      total = total + (jumlahtindakan * 350000);
      if (jumlahtindakan > 3) {
        total = total + 200000;
      }
    }

    if (hari > 5) {
      total = total * 0.9;
    }

    if (pakaiasuransi == true) {
      total = total * 0.7;
    } else {
      total = total * 1.05;
    }

    return total;
  }
}