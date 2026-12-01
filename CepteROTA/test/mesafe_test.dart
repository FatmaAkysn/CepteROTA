import 'package:cepterota/modul_c/mesafe_hesapla.dart';
import 'package:flutter_test/flutter_test.dart';

// C modülü mesafe fonksiyonunun testleri
void main() {
  test('Aynı noktanın mesafesi 0 olmalı', () {
    expect(mesafeHesapla(41.0086, 28.9802, 41.0086, 28.9802), 0);
  });

  test('Ayasofya - Anıtkabir arası yaklaşık 348 km olmalı', () {
    double sonuc = mesafeHesapla(41.0086, 28.9802, 39.9250, 32.8369);
    expect(sonuc, closeTo(348, 5)); // 5 km hata payı bıraktık
  });

  test('A-B mesafesi B-A mesafesine eşit olmalı', () {
    double gidis = mesafeHesapla(41.0, 29.0, 39.9, 32.8);
    double donus = mesafeHesapla(39.9, 32.8, 41.0, 29.0);
    expect(gidis, closeTo(donus, 0.0001));
  });
}
