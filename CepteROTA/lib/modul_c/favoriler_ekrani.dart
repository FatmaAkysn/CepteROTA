import 'package:flutter/material.dart';

import '../modul_b/mekan_detay_ekrani.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';
import 'favori_islemleri.dart';
import 'harita_ekrani.dart';

// C MODÜLÜ (Sümeyye Doğdu) - Favoriler ekranı
//
// favori_islemleri.dart'taki listeyi gösteriyor. Kalbe basınca mekan
// favorilerden çıkıyor ve setState ile liste hemen yenileniyor.
class FavorilerEkrani extends StatefulWidget {
  const FavorilerEkrani({super.key});

  @override
  State<FavorilerEkrani> createState() => _FavorilerEkraniState();
}

class _FavorilerEkraniState extends State<FavorilerEkrani> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: turuncuAppBar('FAVORİLERİM'),
      body: ortalanmisSayfa(
        maxGenislik: 900,
        child: favoriler.isEmpty ? bosListe() : liste(),
      ),
    );
  }

  Widget liste() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('${favoriler.length} kayıtlı mekan',
            style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 4),
        // listeden eleman silerken hata olmasın diye kopyası üzerinde dönüyoruz
        for (final mekan in List.of(favoriler))
          MekanKarti(
            mekan: mekan,
            favori: true,
            onFavoriTap: () {
              setState(() => favoriDegistir(mekan));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${mekan.ad} favorilerden çıkarıldı')),
              );
            },
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MekanDetayEkrani(mekan: mekan),
                ),
              );
              setState(() {}); // detayda favoriden çıkarılmış olabilir
            },
          ),
        const SizedBox(height: 16),
        BordoButon(
          yazi: 'Favorileri Haritada Gör',
          ikon: Icons.map,
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HaritaEkrani()),
            );
            setState(() {});
          },
        ),
      ],
    );
  }

  Widget bosListe() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, size: 64, color: Renkler.kahve),
            SizedBox(height: 12),
            Text('Henüz favori mekanın yok',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            SizedBox(height: 6),
            Text(
              'Mekan detayında veya haritada kalbe basarak ekleyebilirsin.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
