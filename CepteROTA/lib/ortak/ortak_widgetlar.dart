import 'package:flutter/material.dart';

import 'modeller.dart';
import 'renkler.dart';

// Bütün modüllerin kullandığı ortak parçalar. Ekranlar aynı görünsün diye
// üst bar, butonlar ve kartları buradan alıyoruz.

// Turuncu üst bar, başlık ortada ve büyük harfle
AppBar turuncuAppBar(String baslik, {List<Widget>? actions}) {
  return AppBar(
    backgroundColor: Renkler.turuncu,
    foregroundColor: Renkler.koyuYazi,
    centerTitle: true,
    elevation: 0,
    title: Text(
      baslik,
      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
    ),
    actions: actions,
  );
}

// İçeriği ortalayıp genişliğini sınırlıyor (bilgisayar ekranında
// çok yayılmasın diye)
Widget ortalanmisSayfa({required Widget child, double maxGenislik = 760}) {
  return Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxGenislik),
      child: child,
    ),
  );
}

// Bordo ana buton (Kaydet, Tümünü Gör gibi)
class BordoButon extends StatelessWidget {
  final String yazi;
  final IconData? ikon;
  final VoidCallback onPressed;

  const BordoButon({
    super.key,
    required this.yazi,
    required this.onPressed,
    this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Renkler.bordo,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        icon: ikon == null ? const SizedBox() : Icon(ikon, size: 18),
        label: Text(yazi, style: const TextStyle(fontWeight: FontWeight.w600)),
        onPressed: onPressed,
      ),
    );
  }
}

// Çerçeveli ikinci buton (Geri Dön gibi)
class CerceveliButon extends StatelessWidget {
  final String yazi;
  final IconData? ikon;
  final VoidCallback onPressed;

  const CerceveliButon({
    super.key,
    required this.yazi,
    required this.onPressed,
    this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: Renkler.kahve,
          side: const BorderSide(color: Renkler.cerceve),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        icon: ikon == null ? const SizedBox() : Icon(ikon, size: 18),
        label: Text(yazi),
        onPressed: onPressed,
      ),
    );
  }
}

// Şehir, bölge, kategori gibi küçük etiketler
class Etiket extends StatelessWidget {
  final String yazi;
  final IconData? ikon;
  final bool dolu;

  const Etiket({super.key, required this.yazi, this.ikon, this.dolu = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: dolu ? Renkler.kartBej : Colors.white54,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Renkler.cerceve),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[
            Icon(ikon, size: 16, color: Renkler.kahve),
            const SizedBox(width: 6),
          ],
          Text(yazi, style: const TextStyle(color: Renkler.koyuYazi)),
        ],
      ),
    );
  }
}

// Beyaz kutu içinde ikon ve altında küçük yazı (tercih ekranındaki gibi)
class IkonKutusu extends StatelessWidget {
  final IconData ikon;
  final String yazi;
  final Color renk;

  const IkonKutusu({
    super.key,
    required this.ikon,
    required this.yazi,
    this.renk = Renkler.lacivert,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF3F7),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(ikon, color: renk, size: 24),
          Text(
            yazi.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 8, color: renk),
          ),
        ],
      ),
    );
  }
}

// Mekan listesi kartı. B modülünün listesi ve C modülünün favorileri
// aynı kartı kullanıyor.
class MekanKarti extends StatelessWidget {
  final Mekan mekan;
  final bool favori;
  final VoidCallback onTap;
  final VoidCallback? onFavoriTap;

  const MekanKarti({
    super.key,
    required this.mekan,
    required this.onTap,
    this.favori = false,
    this.onFavoriTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Renkler.kartBej,
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              IkonKutusu(ikon: mekan.ikon, yazi: mekan.sehir),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mekan.ad,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Renkler.koyuYazi,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${mekan.sehir} • ${mekan.kategori}',
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.star, color: Colors.amber, size: 18),
              Text(' ${mekan.puan}'),
              IconButton(
                icon: Icon(
                  favori ? Icons.favorite : Icons.favorite_border,
                  color: favori ? Renkler.bordo : Colors.black45,
                ),
                onPressed: onFavoriTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
