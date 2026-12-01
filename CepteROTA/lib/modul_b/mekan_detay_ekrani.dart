import 'package:flutter/material.dart';

import '../modul_c/favori_islemleri.dart';
import '../modul_c/harita_ekrani.dart';
import '../modul_c/mesafe_ekrani.dart';
import '../ortak/modeller.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';
import '../ortak/veriler.dart';

// B MODÜLÜ (Fatma Akyasan) - Mekan detayı ve rota ekleme
// Alttaki üç buton C modülüne (Sümeyye Doğdu) bağlanıyor.
class MekanDetayEkrani extends StatefulWidget {
  final Mekan mekan;

  const MekanDetayEkrani({super.key, required this.mekan});

  @override
  State<MekanDetayEkrani> createState() => _MekanDetayEkraniState();
}

class _MekanDetayEkraniState extends State<MekanDetayEkrani> {
  void git(Widget sayfa) async {
    await Navigator.push(context, MaterialPageRoute(builder: (context) => sayfa));
    setState(() {}); // haritada favori değişmiş olabilir
  }

  @override
  Widget build(BuildContext context) {
    final mekan = widget.mekan;
    final favori = favorideMi(mekan);

    final solKisim = Container(
      height: 220,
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
          Icon(mekan.ikon, size: 70, color: kategoriRengi(mekan.kategori)),
          const SizedBox(height: 8),
          Text(
            mekan.ad.toUpperCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Renkler.lacivert,
            ),
          ),
        ],
      ),
    );

    final sagKisim = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Etiket(yazi: mekan.sehir, ikon: Icons.location_city),
            Etiket(yazi: mekan.kategori, dolu: true),
            Etiket(yazi: '${mekan.puan}', ikon: Icons.star),
          ],
        ),
        const SizedBox(height: 16),
        const Text('Mekan Hakkında',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text(mekan.aciklama, style: const TextStyle(height: 1.5)),
        const SizedBox(height: 6),
        Text('Koordinat: ${mekan.enlem}, ${mekan.boylam}',
            style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 20),
        BordoButon(
          yazi: 'Rotaya Ekle',
          ikon: Icons.add_road,
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${mekan.ad} gezi planına eklendi')),
            );
          },
        ),
        const SizedBox(height: 10),
        CerceveliButon(
          yazi: favori
              ? 'Favorilerden Çıkar (Sümeyye Doğdu)'
              : 'Favorilere Ekle (Sümeyye Doğdu)',
          ikon: favori ? Icons.favorite : Icons.favorite_border,
          onPressed: () => setState(() => favoriDegistir(mekan)),
        ),
        const SizedBox(height: 10),
        CerceveliButon(
          yazi: 'Haritada Gör (Sümeyye Doğdu)',
          ikon: Icons.map_outlined,
          onPressed: () => git(HaritaEkrani(seciliMekan: mekan)),
        ),
        const SizedBox(height: 10),
        CerceveliButon(
          yazi: 'Mesafe Hesapla (Sümeyye Doğdu)',
          ikon: Icons.straighten,
          onPressed: () => git(MesafeEkrani(baslangic: mekan)),
        ),
      ],
    );

    return Scaffold(
      appBar: turuncuAppBar(
        mekan.ad.toUpperCase(),
        actions: [
          IconButton(
            icon: Icon(
              favori ? Icons.favorite : Icons.favorite_border,
              color: favori ? Renkler.bordo : null,
            ),
            onPressed: () => setState(() => favoriDegistir(mekan)),
          ),
        ],
      ),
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
