import 'package:flutter/material.dart';

import '../modul_b/kategori_mekanlar_ekrani.dart';
import '../ortak/modeller.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';

// A MODÜLÜ (Neşe Şeker) - Destinasyon (şehir) detay ekranı
class DestinasyonDetayEkrani extends StatelessWidget {
  final Sehir sehir;

  const DestinasyonDetayEkrani({super.key, required this.sehir});

  @override
  Widget build(BuildContext context) {
    final solKisim = Column(
      children: [
        Container(
          height: 190,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Renkler.acikMavi, Color(0xFFBFE0F0)],
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(sehir.ikon, size: 70, color: Renkler.lacivert),
              Text(
                sehir.ad.toUpperCase(),
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Renkler.lacivert,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: Renkler.bej,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.location_on, color: Renkler.bordo),
                    SizedBox(width: 6),
                    Text('Konum Bilgileri',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Adres: ${sehir.adres}'),
                Text('Koordinat: ${sehir.enlem}, ${sehir.boylam}'),
              ],
            ),
          ),
        ),
      ],
    );

    final sagKisim = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Etiket(yazi: sehir.ad, ikon: Icons.location_city),
            Etiket(yazi: sehir.bolge, ikon: Icons.public),
            Etiket(yazi: sehir.kategori, dolu: true),
          ],
        ),
        const SizedBox(height: 16),
        const Text('Destinasyon Hakkında',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text(sehir.aciklama, style: const TextStyle(height: 1.5)),
        const SizedBox(height: 20),
        BordoButon(
          yazi: 'Kategori ve Mekanlara Geç (Fatma Akyasan)',
          ikon: Icons.map,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => KategoriMekanlarEkrani(sehir: sehir.ad),
              ),
            );
          },
        ),
        const SizedBox(height: 10),
        CerceveliButon(
          yazi: 'Geri Dön',
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );

    return Scaffold(
      appBar: turuncuAppBar(sehir.ad.toUpperCase()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, olcu) {
            if (olcu.maxWidth > 800) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: solKisim),
                  const SizedBox(width: 24),
                  Expanded(child: sagKisim),
                ],
              );
            }
            return Column(
              children: [solKisim, const SizedBox(height: 16), sagKisim],
            );
          },
        ),
      ),
    );
  }
}
