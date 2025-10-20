import 'dart:io';
import 'dart:convert';

int findMaxX(List<int> a, int m) {
  int n = a.length;
  int lo = 0;
  int hi = a.reduce((v, e) => v > e ? v : e);
  int ans = -1;

  while (lo <= hi) {
    int mid = lo + ((hi - lo) >> 1);
    int total = 0;
    for (var v in a) {
      if (v > mid) total += (v - mid);
      if (total >= m) break;
    }

    if (total >= m) {
      ans = mid;
      lo = mid + 1;
    } else {
      hi = mid - 1;
    }
  }
  return ans;
}

void main() {
  // contoh input manual:
  // 10 25
  // 4 2 9 9 5 3 6 7 2 10

  // Jika ingin menggunakan stdin, uncomment bagian berikut:
  /*
  List<String> parts = stdin.readLineSync(encoding: utf8)!.trim().split(RegExp(r'\s+'));
  int n = int.parse(parts[0]);
  int m = int.parse(parts[1]);
  List<int> a = [];
  while (a.length < n) {
    var line = stdin.readLineSync(encoding: utf8);
    if (line == null) break;
    a.addAll(line.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).map(int.parse));
  }
  */

  // Contoh uji:
  List<int> a1 = [4, 2, 9, 9, 5, 3, 6, 7, 2, 10];
  print(findMaxX(a1, 25)); // output: 3

  List<int> a2 = [2, 7, 2, 9, 5];
  print(findMaxX(a2, 5)); // output: 5

  List<int> a3 = [2, 7, 2, 9, 5];
  print(findMaxX(a3, 25)); // output: 0

  List<int> a4 = [2, 7, 2, 9, 5];
  print(findMaxX(a4, 125)); // output: -1
}
