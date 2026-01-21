import 'dart:io';
import 'dart:math';

void main() {
  final random = Random();
  List<String> pilihan = ["gunting", "batu", "kertas"];

  while (true) {
    int randChoice = random.nextInt(3);
    String komputer = pilihan[randChoice];

    stdout.write("Masukan (gunting, batu, kertas) atau 'exit': ");
    String input = (stdin.readLineSync() ?? "").toLowerCase();

    if (input == "exit") {
      break;
    }

    if (input == komputer) {
      print("Benar Sekali! Komputer memilih $komputer.");
      break;
    } else {
      print("Salah! Komputer memilih $komputer. Coba lagi!");
    }
  }
}