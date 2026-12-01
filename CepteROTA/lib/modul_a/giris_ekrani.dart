import 'package:flutter/material.dart';

import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';
import 'tercih_ekrani.dart';

// A MODÜLÜ (Neşe Şeker) - Giriş ekranı
// Demo hesap: demo / Cepte123
class GirisEkrani extends StatefulWidget {
  const GirisEkrani({super.key});

  @override
  State<GirisEkrani> createState() => _GirisEkraniState();
}

class _GirisEkraniState extends State<GirisEkrani> {
  final formKey = GlobalKey<FormState>();
  final kullaniciAdi = TextEditingController();
  final sifre = TextEditingController();
  bool sifreGizli = true;

  void girisYap() {
    if (!formKey.currentState!.validate()) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => TercihEkrani(kullanici: kullaniciAdi.text),
      ),
    );
  }

  InputDecoration alanStili(String ipucu) {
    return InputDecoration(
      hintText: ipucu,
      filled: true,
      fillColor: const Color(0xFFF1D5C8),
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final logo = Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Renkler.kartBej,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.explore_outlined, size: 110, color: Renkler.koyuYazi),
          SizedBox(height: 8),
          Text(
            'CepteROTA',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Şehirleri keşfet, gezini planla ve rotanı tek yerde topla.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Renkler.bordo),
          ),
        ],
      ),
    );

    final form = Form(
      key: formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: kullaniciAdi,
            textAlign: TextAlign.center,
            decoration: alanStili('Kullanıcı adı'),
            validator: (deger) =>
                deger == null || deger.isEmpty ? 'Kullanıcı adı girin' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: sifre,
            obscureText: sifreGizli,
            textAlign: TextAlign.center,
            decoration: alanStili('Şifre').copyWith(
              suffixIcon: IconButton(
                icon: const Icon(Icons.visibility),
                onPressed: () => setState(() => sifreGizli = !sifreGizli),
              ),
            ),
            validator: (deger) => deger == null || deger.length < 6
                ? 'Şifre en az 6 karakter olmalı'
                : null,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Renkler.turuncu,
              foregroundColor: Renkler.koyuYazi,
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 16),
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: girisYap,
            child: const Text('GİRİŞ YAP', style: TextStyle(fontSize: 16)),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'ŞİFREMİ UNUTTUM',
              style: TextStyle(color: Renkler.koyuYazi, fontSize: 12),
            ),
          ),
          const SizedBox(height: 16),
          CerceveliButon(yazi: 'HESAP OLUŞTUR', onPressed: () {}),
          const SizedBox(height: 10),
          CerceveliButon(
            yazi: 'misafir olarak devam et',
            onPressed: () {
              kullaniciAdi.text = 'misafir';
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const TercihEkrani(kullanici: 'misafir'),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          const Text(
            'Demo hesap: demo / Cepte123',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: turuncuAppBar('GİRİŞ YAP'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ortalanmisSayfa(
          maxGenislik: 950,
          // geniş ekranda yan yana, telefonda alt alta
          child: LayoutBuilder(
            builder: (context, olcu) {
              if (olcu.maxWidth > 700) {
                return Row(
                  children: [
                    Expanded(child: logo),
                    const SizedBox(width: 40),
                    Expanded(child: form),
                  ],
                );
              }
              return Column(children: [logo, const SizedBox(height: 24), form]);
            },
          ),
        ),
      ),
    );
  }
}
