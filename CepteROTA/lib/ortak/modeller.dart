import 'package:flutter/material.dart';

// Tercih ekranındaki şehirler (A modülü)
class Sehir {
  final String ad;
  final String bolge;
  final String kategori;
  final String aciklama;
  final String adres;
  final double enlem;
  final double boylam;
  final IconData ikon;

  const Sehir({
    required this.ad,
    required this.bolge,
    required this.kategori,
    required this.aciklama,
    required this.adres,
    required this.enlem,
    required this.boylam,
    required this.ikon,
  });
}

// Şehirlerin içindeki gezilecek mekanlar (B modülü listeliyor,
// C modülü haritada gösteriyor ve favoriye ekliyor)
class Mekan {
  final String ad;
  final String sehir;
  final String kategori;
  final String aciklama;
  final double enlem;
  final double boylam;
  final double puan;
  final IconData ikon;

  const Mekan({
    required this.ad,
    required this.sehir,
    required this.kategori,
    required this.aciklama,
    required this.enlem,
    required this.boylam,
    required this.puan,
    required this.ikon,
  });
}
