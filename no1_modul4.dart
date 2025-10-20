class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Mobil extends Kendaraan {
  void klakson() {
    print("Mobil membunyikan klakson: Tin tin!");
  }
}

class Motor extends Kendaraan {
  @override
  void jalan() {
    print("Motor melaju di jalan raya");
  }

  void bunyiMesin() {
    print("Motor berbunyi: Brummm!");
  }
}

class Pesawat extends Kendaraan {
  void terbang() {
    print("Pesawat sedang terbang di angkasa");
  }

  @override
  void jalan() {
    print("Pesawat bergerak di landasan");
  }
}

void main() {
  print("=== Kode A (Mobil) ===");
  var k = Kendaraan();
  k.jalan();

  var m = Mobil();
  m.jalan();
  m.klakson();

  print("\n=== Kode B (Motor) ===");
  var motor = Motor();
  motor.jalan();
  motor.bunyiMesin();

  print("\n=== Tambahan (Pesawat) ===");
  var p = Pesawat();
  p.jalan();
  p.terbang();
}
