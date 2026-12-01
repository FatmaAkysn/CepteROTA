import 'package:flutter/material.dart';

import '../modul_c/favori_islemleri.dart';
import '../ortak/modeller.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';
import '../ortak/veriler.dart';
import 'mekan_detay_ekrani.dart';

// B MODÜLÜ (Fatma Akyasan) - Kategori ve mekanlar ekranı
// sehir boş gelirse bütün şehirlerin mekanları listeleniyor.
class KategoriMekanlarEkrani extends StatefulWidget {
  final String? sehir;

  const KategoriMekanlarEkrani({super.key, this.sehir});

  @override
  State<KategoriMekanlarEkrani> createState() => _KategoriMekanlarEkraniState();
}

class _KategoriMekanlarEkraniState extends State<KategoriMekanlarEkrani> {
  String secilenKategori = 'Tümü';

  @override
  Widget build(BuildContext context) {
    final List<Mekan> liste = mekanlar.where((m) {
      final sehirUyuyor = widget.sehir == null || m.sehir == widget.sehir;
      final kategoriUyuyor =
          secilenKategori == 'Tümü' || m.kategori == secilenKategori;
      return sehirUyuyor && kategoriUyuyor;
    }).toList();

    return Scaffold(
      appBar: turuncuAppBar(
        widget.sehir == null
            ? 'KATEGORİ VE MEKANLAR'
            : '${widget.sehir!.toUpperCase()} MEKANLARI',
      ),
      body: ortalanmisSayfa(
        maxGenislik: 900,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final k in ['Tümü', ...kategoriler])
                  ChoiceChip(
                    label: Text(k),
                    selected: secilenKategori == k,
                    selectedColor: Renkler.turuncu,
                    onSelected: (_) => setState(() => secilenKategori = k),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text('${liste.length} mekan bulundu',
                style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 4),
            for (final mekan in liste)
              MekanKarti(
                mekan: mekan,
                favori: favorideMi(mekan),
                onFavoriTap: () => setState(() => favoriDegistir(mekan)),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MekanDetayEkrani(mekan: mekan),
                    ),
                  );
                  // detayda favori değişmiş olabilir, listeyi yenile
                  setState(() {});
                },
              ),
          ],
        ),
      ),
    );
  }
}
