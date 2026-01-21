import 'dart:io';
import "dart:math";

void main() {
  Random random = new Random();
  int angkaAcak = random.nextInt(100) + 1;
  int tebakan = 0;

  print("Tebak angka antara 1 sampai 100:");

  while (tebakan != angkaAcak) {
    String? input = stdin.readLineSync();
    if (input != null) {
      tebakan = int.parse(input);

      if (tebakan < angkaAcak) {
        print("Terlalu kecil! Coba lagi:");
      } else if (tebakan > angkaAcak) {
        print("Terlalu besar! Coba lagi:");
      } else {
        print("Selamat! Tebakan Anda tepat.");
      }
    }
  }

}