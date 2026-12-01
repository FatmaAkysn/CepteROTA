import '../ortak/modeller.dart';
import '../ortak/veriler.dart';

// C MODÜLÜ (Sümeyye Doğdu) - Favori işlemleri
//
// Favoriler şimdilik bu listede, yani bellekte tutuluyor. Uygulama
// kapanınca sıfırlanıyor; sonraki raporda SQLite'a kaydedilecek.
// B modülündeki ekranlar da favori kalbi için bu fonksiyonları kullanıyor.

// başlangıçta örnek olsun diye iki mekanı favoriye ekledik
final List<Mekan> favoriler = [mekanlar[0], mekanlar[9]];

bool favorideMi(Mekan mekan) {
  return favoriler.contains(mekan);
}

// favorideyse çıkarıyor, değilse ekliyor
void favoriDegistir(Mekan mekan) {
  if (favoriler.contains(mekan)) {
    favoriler.remove(mekan);
  } else {
    favoriler.add(mekan);
  }
}
