import 'package:flutter/material.dart';

import '../modul_b/kategori_mekanlar_ekrani.dart';
import '../modul_c/favoriler_ekrani.dart';
import '../modul_c/harita_ekrani.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';
import '../ortak/veriler.dart';
import 'destinasyon_detay_ekrani.dart';
import 'giris_ekrani.dart';
import 'yeni_gezi_ekrani.dart';

// A MODÜLÜ (Neşe Şeker) - Tercih ekranı
class TercihEkrani extends StatelessWidget {
  final String kullanici;

  const TercihEkrani({super.key, required this.kullanici});

  void git(BuildContext context, Widget sayfa) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => sayfa));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Renkler.turuncu,
      appBar: AppBar(
        backgroundColor: Renkler.turuncu,
        foregroundColor: Renkler.koyuYazi,
        centerTitle: true,
        title: const Text(
          'TERCİH EKRANI',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.dark_mode), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const GirisEkrani()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ortalanmisSayfa(
          maxGenislik: 900,
          child: Column(
            children: [
              Text('Aktif kullanıcı: $kullanici'),
              const SizedBox(height: 12),
              // GPS satırı (şimdilik sabit yazı)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Renkler.bej,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_off, size: 18),
                    const SizedBox(width: 8),
                    const Expanded(child: Text('GPS konumu alınıyor...')),
                    TextButton(onPressed: () {}, child: const Text('GPS Al')),
                    TextButton(onPressed: () {}, child: const Text('Manuel')),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              tercihButonu('YENİ GEZİ +', () => git(context, const YeniGeziEkrani())),
              const SizedBox(height: 12),
              // şehir kartları: geniş ekranda 2 sütun
              GridView.count(
                crossAxisCount: MediaQuery.of(context).size.width > 700 ? 2 : 1,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: MediaQuery.of(context).size.width > 700 ? 4.8 : 4.2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  for (final sehir in sehirler)
                    Card(
                      color: Renkler.kartBej,
                      margin: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: InkWell(
                        onTap: () =>
                            git(context, DestinasyonDetayEkrani(sehir: sehir)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            children: [
                              IkonKutusu(ikon: sehir.ikon, yazi: sehir.ad),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(sehir.ad,
                                        style: const TextStyle(fontSize: 20)),
                                    Text(
                                      '${sehir.bolge} • ${sehir.kategori}',
                                      style: const TextStyle(color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 230,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Renkler.bordo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: const RoundedRectangleBorder(),
                  ),
                  onPressed: () => git(context, const KategoriMekanlarEkrani()),
                  child: const Text('TÜMÜNÜ GÖR',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('HIZLI KEŞFE BAŞLA (1 PLAN)',
                    style: TextStyle(color: Renkler.koyuYazi, fontSize: 12)),
              ),
              const SizedBox(height: 8),
              // C modülüne (Sümeyye Doğdu) geçiş butonları
              Row(
                children: [
                  Expanded(
                    child: tercihButonu(
                      'HARİTADA KEŞFET',
                      () => git(context, const HaritaEkrani()),
                      ikon: Icons.map_outlined,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: tercihButonu(
                      'FAVORİLERİM',
                      () => git(context, const FavorilerEkrani()),
                      ikon: Icons.favorite_border,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget tercihButonu(String yazi, VoidCallback onTap, {IconData? ikon}) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFEFD2A6),
          foregroundColor: Renkler.koyuYazi,
          elevation: 2,
          shape: const RoundedRectangleBorder(),
        ),
        icon: ikon == null ? const SizedBox() : Icon(ikon),
        label: Text(
          yazi,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        onPressed: onTap,
      ),
    );
  }
}
