import 'package:flutter/material.dart';

import '../ortak/ortak_widgetlar.dart';
import '../ortak/renkler.dart';
import '../ortak/veriler.dart';

// A MODÜLÜ (Neşe Şeker) - Yeni gezi planı ekranı
class YeniGeziEkrani extends StatefulWidget {
  const YeniGeziEkrani({super.key});

  @override
  State<YeniGeziEkrani> createState() => _YeniGeziEkraniState();
}

class _YeniGeziEkraniState extends State<YeniGeziEkrani> {
  final formKey = GlobalKey<FormState>();
  String secilenSehir = 'Trabzon';
  String secilenKategori = 'Tarihî';
  DateTimeRange? tarih;

  String tarihYazisi() {
    if (tarih == null) return 'Tarih seç';
    String yaz(DateTime t) =>
        '${t.day.toString().padLeft(2, '0')}.${t.month.toString().padLeft(2, '0')}.${t.year}';
    return 'Tarih: ${yaz(tarih!.start)} - ${yaz(tarih!.end)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: turuncuAppBar('YENİ GEZİ PLANI'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ortalanmisSayfa(
          maxGenislik: 640,
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Gezi Başlığı',
                    border: OutlineInputBorder(),
                  ),
                  validator: (deger) => deger == null || deger.trim().isEmpty
                      ? 'Gezi başlığı boş olamaz'
                      : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: secilenSehir,
                  decoration: const InputDecoration(
                    labelText: 'Şehir',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final s in sehirler)
                      DropdownMenuItem(value: s.ad, child: Text(s.ad)),
                  ],
                  onChanged: (deger) => setState(() => secilenSehir = deger!),
                ),
                const SizedBox(height: 12),
                const Text('Gezi Kategorisi',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final k in kategoriler)
                      ChoiceChip(
                        label: Text(k),
                        selected: secilenKategori == k,
                        selectedColor: Renkler.turuncu,
                        onSelected: (_) => setState(() => secilenKategori = k),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                CerceveliButon(
                  yazi: tarihYazisi(),
                  ikon: Icons.calendar_month,
                  onPressed: () async {
                    final secim = await showDateRangePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2028),
                    );
                    if (secim != null) setState(() => tarih = secim);
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  maxLines: 3,
                  maxLength: 200,
                  decoration: const InputDecoration(
                    hintText: 'Not (İsteğe bağlı)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                BordoButon(
                  yazi: 'Gezi Planını Kaydet',
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Gezi planı kaydedildi')),
                    );
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
