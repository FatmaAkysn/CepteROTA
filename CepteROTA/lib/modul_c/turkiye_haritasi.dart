import 'package:flutter/material.dart';

// C MODÜLÜ (Sümeyye Doğdu) - Türkiye haritası çizimi
//
// Gerçek harita paketi (Google Maps) API anahtarı istediği için şimdilik
// Türkiye'nin sınırını kendimiz çiziyoruz. Sınır noktaları yaklaşık
// enlem/boylam değerleri, CustomPainter ile birleştirip çiziyoruz.

// Haritanın kapsadığı alan (kutunun köşeleri)
const double enKucukEnlem = 35.6;
const double enBuyukEnlem = 42.4;
const double enKucukBoylam = 25.6;
const double enBuyukBoylam = 45.0;

// Enlem/boylamı kutunun içindeki x, y noktasına çeviriyor.
// Boylam batıdan doğuya arttığı için x'e, enlem güneyden kuzeye arttığı
// için y'ye denk geliyor. Ekranda y aşağı doğru arttığı için enlemi
// en büyük enlemden çıkarıyoruz.
Offset konumuNoktayaCevir(double enlem, double boylam, Size boyut) {
  double x = (boylam - enKucukBoylam) / (enBuyukBoylam - enKucukBoylam) * boyut.width;
  double y = (enBuyukEnlem - enlem) / (enBuyukEnlem - enKucukEnlem) * boyut.height;
  return Offset(x, y);
}

class TurkiyeHaritasi extends CustomPainter {
  // [enlem, boylam] şeklinde sınır noktaları
  final List<List<double>> sinir = const [
    [41.85, 26.35], [41.95, 27.6], [41.25, 28.9], [41.2, 29.9],
    [41.1, 31.3], [41.6, 32.4], [42.05, 33.6], [42.05, 35.2],
    [41.6, 36.2], [41.3, 37.2], [40.95, 38.4], [41.0, 39.8],
    [41.5, 41.5], [41.55, 42.6], [41.15, 43.4], [40.6, 43.7],
    [40.0, 44.6], [39.4, 44.4], [38.3, 44.3], [37.6, 44.6],
    [37.15, 44.2], [37.1, 42.6], [36.9, 41.0], [36.8, 39.5],
    [36.7, 38.0], [36.75, 37.0], [36.2, 36.7], [35.9, 36.15],
    [36.6, 35.6], [36.8, 34.6], [36.15, 33.3], [36.2, 32.3],
    [36.85, 30.6], [36.3, 30.0], [36.55, 28.6], [37.0, 27.4],
    [38.0, 26.9], [38.4, 26.3], [39.2, 26.7], [39.6, 26.1],
    [40.1, 26.2], [40.6, 26.05], [41.3, 26.3],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final yol = Path();
    for (int i = 0; i < sinir.length; i++) {
      final nokta = konumuNoktayaCevir(sinir[i][0], sinir[i][1], size);
      if (i == 0) {
        yol.moveTo(nokta.dx, nokta.dy);
      } else {
        yol.lineTo(nokta.dx, nokta.dy);
      }
    }
    yol.close();

    // içi açık bej, kenarı turuncu
    canvas.drawPath(yol, Paint()..color = const Color(0xFFF6E8D2));
    canvas.drawPath(
      yol,
      Paint()
        ..color = const Color(0xFFE0953A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
