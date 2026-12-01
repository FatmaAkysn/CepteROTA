import 'package:flutter/material.dart';

import '../ortak/modeller.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';
import '../ortak/veriler.dart';
import 'mesafe_hesapla.dart';

// C MODÜLÜ (Sümeyye Doğdu) - Mesafe hesaplama ekranı
//
// Kullanıcı başlangıç ve varış mekanını seçiyor, mesafe_hesapla.dart'taki
// fonksiyonla aradaki kuş uçuşu mesafe hesaplanıyor.
// Form kontrolü: iki alan da seçilmeli ve aynı mekan seçilemez.
class MesafeEkrani extends StatefulWidget {
  final Mekan? baslangic; // detay veya haritadan gelindiyse dolu geliyor

  const MesafeEkrani({super.key, this.baslangic});

  @override
  State<MesafeEkrani> createState() => _MesafeEkraniState();
}

class _MesafeEkraniState extends State<MesafeEkrani> {
  final formKey = GlobalKey<FormState>();
  Mekan? baslangic;
  Mekan? varis;
  double? sonuc;

  @override
  void initState() {
    super.initState();
    baslangic = widget.baslangic;
  }

  void hesapla() {
    if (!formKey.currentState!.validate()) {
      setState(() => sonuc = null);
      return;
    }
    setState(() {
      sonuc = mesafeHesapla(
        baslangic!.enlem,
        baslangic!.boylam,
        varis!.enlem,
        varis!.boylam,
      );
    });
  }

  // Başlangıç ile varışı yer değiştiriyor
  void yerDegistir() {
    setState(() {
      final gecici = baslangic;
      baslangic = varis;
      varis = gecici;
      sonuc = null;
    });
  }

  Widget mekanSecici(String baslik, Mekan? deger, ValueChanged<Mekan?> degisince) {
    return DropdownButtonFormField<Mekan>(
      // seçim değişince alanın yenilenmesi için key veriyoruz
      key: ValueKey('$baslik-${deger?.ad}'),
      value: deger,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: baslik,
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white54,
      ),
      items: [
        for (final m in mekanlar)
          DropdownMenuItem(value: m, child: Text('${m.ad} (${m.sehir})')),
      ],
      onChanged: (m) {
        degisince(m);
        setState(() => sonuc = null);
      },
      validator: (m) {
        if (m == null) return 'Lütfen bir mekan seçin';
        if (baslangic != null && baslangic == varis) {
          return 'Başlangıç ve varış aynı olamaz';
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: turuncuAppBar('MESAFE HESAPLA'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ortalanmisSayfa(
          maxGenislik: 640,
          child: Form(
            key: formKey,
            child: Column(
              children: [
                mekanSecici('Başlangıç noktası', baslangic,
                    (m) => baslangic = m),
                IconButton(
                  tooltip: 'Yer değiştir',
                  icon: const Icon(Icons.swap_vert, color: Renkler.kahve),
                  onPressed: yerDegistir,
                ),
                mekanSecici('Varış noktası', varis, (m) => varis = m),
                const SizedBox(height: 20),
                BordoButon(
                  yazi: 'MESAFEYİ HESAPLA',
                  ikon: Icons.straighten,
                  onPressed: hesapla,
                ),
                const SizedBox(height: 20),
                if (sonuc != null) sonucKarti(sonuc!),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget sonucKarti(double km) {
    // ortalama hızlarla tahmini süre: araba 80 km/sa, yürüme 5 km/sa
    final arabaSaat = km / 80;
    final yurumeSaat = km / 5;

    return Card(
      color: Renkler.kartBej,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text('${baslangic!.ad}  ›  ${varis!.ad}',
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            const Text('Kuş uçuşu mesafe',
                style: TextStyle(color: Colors.black54)),
            Text(
              mesafeYazisi(km),
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Renkler.bordo,
              ),
            ),
            const Divider(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.directions_car, color: Renkler.kahve),
                const SizedBox(width: 6),
                Text('Araçla ~${arabaSaat.toStringAsFixed(1)} saat'),
                // 10 km'den kısaysa yürüme süresini de gösteriyoruz
                if (km < 10) ...[
                  const SizedBox(width: 20),
                  const Icon(Icons.directions_walk, color: Renkler.kahve),
                  const SizedBox(width: 6),
                  Text('Yürüyerek ~${(yurumeSaat * 60).round()} dk'),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
