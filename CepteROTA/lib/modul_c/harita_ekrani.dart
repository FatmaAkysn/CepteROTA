import 'package:flutter/material.dart';

import '../modul_b/mekan_detay_ekrani.dart';
import '../ortak/modeller.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';
import '../ortak/veriler.dart';
import 'favori_islemleri.dart';
import 'mesafe_ekrani.dart';
import 'turkiye_haritasi.dart';

// C MODÜLÜ (Sümeyye Doğdu) - Harita ekranı
//
// Mekanlar enlem ve boylamlarına göre Türkiye haritasında işaretleniyor.
// Bir işarete dokununca altta o mekanın kartı açılıyor; oradan mekan
// detayına (B modülü), mesafe ekranına gidiliyor ya da favoriye ekleniyor.
// Mekan detayından gelindiyse o mekan seçili olarak açılıyor.
class HaritaEkrani extends StatefulWidget {
  final Mekan? seciliMekan;

  const HaritaEkrani({super.key, this.seciliMekan});

  @override
  State<HaritaEkrani> createState() => _HaritaEkraniState();
}

class _HaritaEkraniState extends State<HaritaEkrani> {
  Mekan? secili;
  bool sadeceFavoriler = false;

  @override
  void initState() {
    super.initState();
    secili = widget.seciliMekan;
  }

  @override
  Widget build(BuildContext context) {
    final gosterilecekler = sadeceFavoriler ? favoriler : mekanlar;

    return Scaffold(
      appBar: turuncuAppBar('HARİTA'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ortalanmisSayfa(
          maxGenislik: 900,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // tüm mekanlar / sadece favoriler seçimi
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: Text('Tüm Mekanlar (${mekanlar.length})'),
                    selected: !sadeceFavoriler,
                    selectedColor: Renkler.turuncu,
                    onSelected: (_) => setState(() => sadeceFavoriler = false),
                  ),
                  ChoiceChip(
                    label: Text('Favorilerim (${favoriler.length})'),
                    selected: sadeceFavoriler,
                    selectedColor: Renkler.turuncu,
                    onSelected: (_) => setState(() {
                      sadeceFavoriler = true;
                      secili = null;
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              haritaAlani(gosterilecekler),
              const SizedBox(height: 8),
              renkAciklamasi(),
              const Text(
                'Yakınlaştırmak için iki parmakla (bilgisayarda Ctrl + tekerlek) büyütün.',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 12),
              if (secili == null)
                const Card(
                  color: Renkler.kartBej,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Icon(Icons.touch_app, color: Renkler.kahve),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Bilgilerini görmek için haritadaki bir işarete dokunun.',
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                seciliMekanKarti(secili!),
            ],
          ),
        ),
      ),
    );
  }

  Widget haritaAlani(List<Mekan> liste) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFCFE4EF), // deniz rengi
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Renkler.cerceve),
      ),
      // Türkiye'nin eni boyunun yaklaşık 2.3 katı
      child: AspectRatio(
        aspectRatio: 2.3,
        // LayoutBuilder kutunun gerçek boyutunu veriyor,
        // işaretleri bu boyuta göre yerleştiriyoruz
        // InteractiveViewer ile harita yakınlaştırılabiliyor; aynı şehirdeki
        // işaretler üst üste geldiğinde yakınlaştırınca ayrılıyor
        child: InteractiveViewer(
          maxScale: 8,
          child: LayoutBuilder(
            builder: (context, olcu) {
              final boyut = Size(olcu.maxWidth, olcu.maxHeight);
              return Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: TurkiyeHaritasi()),
                  ),
                  for (final mekan in liste) isaret(mekan, boyut),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget isaret(Mekan mekan, Size boyut) {
    final nokta = konumuNoktayaCevir(mekan.enlem, mekan.boylam, boyut);
    final seciliMi = secili == mekan;
    final double ikonBoyutu = seciliMi ? 40 : 30;

    return Positioned(
      // ikonun alt ucu tam noktaya gelsin diye kaydırıyoruz
      left: nokta.dx - ikonBoyutu / 2,
      top: nokta.dy - ikonBoyutu,
      child: GestureDetector(
        onTap: () => setState(() => secili = mekan),
        child: Tooltip(
          message: mekan.ad,
          child: Icon(
            Icons.location_on,
            size: ikonBoyutu,
            color: seciliMi ? Renkler.bordo : kategoriRengi(mekan.kategori),
          ),
        ),
      ),
    );
  }

  Widget renkAciklamasi() {
    return Wrap(
      spacing: 14,
      runSpacing: 4,
      children: [
        for (final k in kategoriler)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, size: 10, color: kategoriRengi(k)),
              const SizedBox(width: 4),
              Text(k, style: const TextStyle(fontSize: 12)),
            ],
          ),
      ],
    );
  }

  Widget seciliMekanKarti(Mekan mekan) {
    final favori = favorideMi(mekan);
    return Card(
      color: Renkler.kartBej,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                IkonKutusu(ikon: mekan.ikon, yazi: mekan.sehir),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(mekan.ad, style: const TextStyle(fontSize: 18)),
                      Text('${mekan.sehir} • ${mekan.kategori}',
                          style: const TextStyle(color: Colors.black54)),
                      Text('Koordinat: ${mekan.enlem}, ${mekan.boylam}',
                          style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    favori ? Icons.favorite : Icons.favorite_border,
                    color: favori ? Renkler.bordo : Colors.black45,
                  ),
                  onPressed: () => setState(() => favoriDegistir(mekan)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CerceveliButon(
                    yazi: 'Detaya Git',
                    ikon: Icons.info_outline,
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MekanDetayEkrani(mekan: mekan),
                        ),
                      );
                      setState(() {});
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BordoButon(
                    yazi: 'Mesafe Hesapla',
                    ikon: Icons.straighten,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MesafeEkrani(baslangic: mekan),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
