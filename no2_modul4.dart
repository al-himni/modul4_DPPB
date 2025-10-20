class RekeningBank {
  double _saldo = 0; // private

  void setor(double jumlah) {
    if (jumlah <= 0) {
      print("Nilai setor harus positif. Setor dibatalkan.");
      return;
    }
    _saldo += jumlah;
    print("Setor berhasil: $jumlah");
  }

  void tarik(double jumlah) {
    if (jumlah <= 0) {
      print("Nilai tarik harus positif. Tarik dibatalkan.");
      return;
    }
    if (_saldo >= jumlah) {
      _saldo -= jumlah;
      print("Tarik berhasil: $jumlah");
    } else {
      print("Saldo tidak cukup!");
    }
  }

  double get saldo => _saldo;
}

void main() {
  var r = RekeningBank();
  r.setor(1000);
  print("Saldo: ${r.saldo}");

  r.tarik(500);
  print("Saldo: ${r.saldo}");

  r.setor(-200); // uji validasi
  r.tarik(10000); // uji saldo tidak cukup
}
