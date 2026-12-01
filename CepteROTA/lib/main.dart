import 'package:flutter/material.dart';

import 'modul_a/giris_ekrani.dart';
import 'ortak/renkler.dart';

void main() {
  runApp(const CepteRotaApp());
}

class CepteRotaApp extends StatelessWidget {
  const CepteRotaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CepteROTA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Renkler.turuncu,
          primary: Renkler.kahve,
        ),
        scaffoldBackgroundColor: Renkler.bej,
      ),
      home: const GirisEkrani(),
    );
  }
}
