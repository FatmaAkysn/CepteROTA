import 'package:flutter/material.dart';

import 'modeller.dart';

// Henüz veritabanı yok, uygulama bu örnek verilerle çalışıyor.

const List<String> kategoriler = ['Tarihî', 'Doğa', 'Kültür', 'Sahil', 'Gastronomi'];

// Haritada işaretleri kategoriye göre renklendirmek için
Color kategoriRengi(String kategori) {
  switch (kategori) {
    case 'Tarihî':
      return const Color(0xFF8D4E2F);
    case 'Doğa':
      return const Color(0xFF3E8E5A);
    case 'Kültür':
      return const Color(0xFF5C6BC0);
    case 'Sahil':
      return const Color(0xFF1E88C8);
    default:
      return const Color(0xFFE0953A);
  }
}

const List<Sehir> sehirler = [
  Sehir(
    ad: 'Trabzon',
    bolge: 'Karadeniz',
    kategori: 'Doğa',
    aciklama: 'Yeşil yaylaları, Karadeniz sahili, Ayasofya Camii ve Sümela '
        'Manastırı ile hem tarih hem doğa turizminin öne çıkan şehri.',
    adres: 'Ortahisar / Trabzon',
    enlem: 41.0027,
    boylam: 39.7168,
    ikon: Icons.mosque,
  ),
  Sehir(
    ad: 'Ankara',
    bolge: 'İç Anadolu',
    kategori: 'Tarihî',
    aciklama: 'Anıtkabir, Ankara Kalesi ve müzeleriyle Cumhuriyet tarihinin '
        'merkezi olan başkent.',
    adres: 'Çankaya / Ankara',
    enlem: 39.9334,
    boylam: 32.8597,
    ikon: Icons.account_balance,
  ),
  Sehir(
    ad: 'İzmir',
    bolge: 'Ege',
    kategori: 'Sahil',
    aciklama: 'Kordon boyu, Kemeraltı Çarşısı ve yakınındaki koylarıyla '
        'deniz ve şehir hayatını birleştiren Ege şehri.',
    adres: 'Konak / İzmir',
    enlem: 38.4237,
    boylam: 27.1428,
    ikon: Icons.location_city,
  ),
  Sehir(
    ad: 'İstanbul',
    bolge: 'Marmara',
    kategori: 'Kültür',
    aciklama: 'Tarihi yarımadası, Boğaz\'ı ve çarşılarıyla iki kıtayı '
        'birleştiren kültür başkenti.',
    adres: 'Fatih / İstanbul',
    enlem: 41.0082,
    boylam: 28.9784,
    ikon: Icons.castle,
  ),
];

const List<Mekan> mekanlar = [
  // Trabzon
  Mekan(
    ad: 'Sümela Manastırı',
    sehir: 'Trabzon',
    kategori: 'Tarihî',
    aciklama: 'Altındere Vadisi\'nde sarp bir kayalığa kurulmuş manastır.',
    enlem: 40.6903,
    boylam: 39.6581,
    puan: 4.7,
    ikon: Icons.church,
  ),
  Mekan(
    ad: 'Uzungöl',
    sehir: 'Trabzon',
    kategori: 'Doğa',
    aciklama: 'Ormanlarla çevrili göl kıyısında yürüyüş ve yayla turları.',
    enlem: 40.6195,
    boylam: 40.2970,
    puan: 4.6,
    ikon: Icons.landscape,
  ),
  Mekan(
    ad: 'Ayasofya Camii',
    sehir: 'Trabzon',
    kategori: 'Tarihî',
    aciklama: 'Freskleriyle bilinen 13. yüzyıl yapısı, deniz manzaralı bahçesiyle.',
    enlem: 41.0050,
    boylam: 39.6918,
    puan: 4.5,
    ikon: Icons.mosque,
  ),
  // Ankara
  Mekan(
    ad: 'Anıtkabir',
    sehir: 'Ankara',
    kategori: 'Tarihî',
    aciklama: 'Atatürk\'ün anıt mezarı ve Kurtuluş Savaşı müzesi.',
    enlem: 39.9250,
    boylam: 32.8369,
    puan: 4.9,
    ikon: Icons.account_balance,
  ),
  Mekan(
    ad: 'Anadolu Medeniyetleri Müzesi',
    sehir: 'Ankara',
    kategori: 'Kültür',
    aciklama: 'Anadolu\'nun binlerce yıllık tarihini anlatan ödüllü müze.',
    enlem: 39.9385,
    boylam: 32.8618,
    puan: 4.8,
    ikon: Icons.museum,
  ),
  Mekan(
    ad: 'Ankara Kalesi',
    sehir: 'Ankara',
    kategori: 'Tarihî',
    aciklama: 'Şehri tepeden gören kale ve çevresindeki eski Ankara evleri.',
    enlem: 39.9410,
    boylam: 32.8647,
    puan: 4.5,
    ikon: Icons.fort,
  ),
  // İzmir
  Mekan(
    ad: 'Saat Kulesi',
    sehir: 'İzmir',
    kategori: 'Kültür',
    aciklama: 'Konak Meydanı\'ndaki şehrin simgesi olan tarihi kule.',
    enlem: 38.4189,
    boylam: 27.1287,
    puan: 4.6,
    ikon: Icons.access_time,
  ),
  Mekan(
    ad: 'Kemeraltı Çarşısı',
    sehir: 'İzmir',
    kategori: 'Gastronomi',
    aciklama: 'Boyoz, kumru ve Türk kahvesi durakları ile tarihi çarşı.',
    enlem: 38.4192,
    boylam: 27.1305,
    puan: 4.5,
    ikon: Icons.restaurant,
  ),
  Mekan(
    ad: 'Ilıca Plajı',
    sehir: 'İzmir',
    kategori: 'Sahil',
    aciklama: 'Çeşme\'de sığ ve berrak suyuyla bilinen uzun kumsal.',
    enlem: 38.3203,
    boylam: 26.3767,
    puan: 4.7,
    ikon: Icons.beach_access,
  ),
  // İstanbul
  Mekan(
    ad: 'Ayasofya',
    sehir: 'İstanbul',
    kategori: 'Tarihî',
    aciklama: 'Bizans ve Osmanlı izlerini taşıyan, şehrin en bilinen yapısı.',
    enlem: 41.0086,
    boylam: 28.9802,
    puan: 4.8,
    ikon: Icons.mosque,
  ),
  Mekan(
    ad: 'Galata Kulesi',
    sehir: 'İstanbul',
    kategori: 'Kültür',
    aciklama: 'Haliç ve Boğaz manzarasının görüldüğü tarihi kule.',
    enlem: 41.0256,
    boylam: 28.9741,
    puan: 4.6,
    ikon: Icons.castle,
  ),
  Mekan(
    ad: 'Kapalıçarşı',
    sehir: 'İstanbul',
    kategori: 'Gastronomi',
    aciklama: 'Yüzlerce dükkânı ve lokantasıyla dünyanın en eski çarşılarından.',
    enlem: 41.0107,
    boylam: 28.9681,
    puan: 4.4,
    ikon: Icons.storefront,
  ),
];
