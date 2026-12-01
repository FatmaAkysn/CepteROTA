import 'dart:math';

// C MODÜLÜ (Sümeyye Doğdu) - Mesafe hesaplama
//
// İki noktanın enlem ve boylamını alıp aralarındaki kuş uçuşu mesafeyi
// kilometre olarak buluyor. Dünya yuvarlak olduğu için düz çizgi formülü
// yerine Haversine formülünü kullandık.
//
//   a = sin²(Δenlem/2) + cos(enlem1) * cos(enlem2) * sin²(Δboylam/2)
//   c = 2 * atan2(√a, √(1−a))
//   mesafe = R * c        (R = Dünya'nın yarıçapı = 6371 km)

const double dunyaYaricapi = 6371; // km

double mesafeHesapla(
  double enlem1,
  double boylam1,
  double enlem2,
  double boylam2,
) {
  // sin ve cos radyan istediği için önce dereceyi çeviriyoruz
  double enlemFarki = dereceyiRadyanaCevir(enlem2 - enlem1);
  double boylamFarki = dereceyiRadyanaCevir(boylam2 - boylam1);

  double a = sin(enlemFarki / 2) * sin(enlemFarki / 2) +
      cos(dereceyiRadyanaCevir(enlem1)) *
          cos(dereceyiRadyanaCevir(enlem2)) *
          sin(boylamFarki / 2) *
          sin(boylamFarki / 2);

  double c = 2 * atan2(sqrt(a), sqrt(1 - a));

  return dunyaYaricapi * c;
}

double dereceyiRadyanaCevir(double derece) {
  return derece * pi / 180;
}

// 1 km'den kısa mesafeyi metre olarak yazıyor
String mesafeYazisi(double km) {
  if (km < 1) return '${(km * 1000).round()} m';
  return '${km.toStringAsFixed(1)} km';
}
