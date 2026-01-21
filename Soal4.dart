import 'dart:io';
import 'dart:math';

void main() {
  prima();
}

void prima() {
  stdout.write("Masukkan sebuah angka: ");
  String input = stdin.readLineSync() ?? "";
  int angkaInt = int.tryParse(input) ?? 0;

  if (angkaInt <= 1) {
    print("$angkaInt bukan bilangan prima");
    return;
  }

  bool isPrima = true;

  for (int i = 2; i <= sqrt(angkaInt); i++) {
    if (angkaInt % i == 0) {
      isPrima = false;
      break;
    }
  }

  if (isPrima) {
    print("$angkaInt adalah bilangan prima");
  } else {
    print("$angkaInt bukan bilangan prima");
  }
}