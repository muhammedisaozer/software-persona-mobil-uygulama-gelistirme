# Software Persona Mobil Uygulama Geliştirme

## Mini Katalog - Spor Mağazası

Flutter eğitimi için yaptığım mini katalog uygulaması. Konu olarak spor ürünleri ve ayakkabı seçtim.

Uygulamada ürünler listeleniyor, arama yapılabiliyor ve kategoriye göre filtrelenebiliyor. Ürüne tıklayınca detay sayfası açılıyor, oradan sepete eklenebiliyor. Sepette adet değiştirilebiliyor ve sipariş tamamlanabiliyor (gerçek ödeme yok).

## Flutter Sürümü

- Flutter 3.50.1
- Dart 3.14.0

Ekstra paket kullanmadım, sadece `material.dart` var.

## Ekranlar

| Ana Sayfa | Ürün Detayı | Sepet |
|-----------|-------------|-------|
| ![Ana sayfa](screenshots/1_ana_sayfa.jpg) | ![Ürün detayı](screenshots/2_urun_detay.jpg) | ![Sepet](screenshots/3_sepet.jpg) |

| Sipariş | Boş Sepet |
|---------|-----------|
| ![Sipariş](screenshots/4_siparis.jpg) | ![Boş sepet](screenshots/5_bos_sepet.jpg) |

## Nasıl Çalıştırılır

```bash
git clone https://github.com/muhammedisaozer/software-persona-mobil-uygulama-gelistirme.git
cd software-persona-mobil-uygulama-gelistirme
flutter pub get
flutter run
```

Emülatör veya telefon bağlı olmalı. Chrome'da açmak için `flutter run -d chrome` yazılabilir.

## Klasörler

- `lib/models` → Product ve Cart sınıfları
- `lib/data` → JSON'dan ürünleri okuyan servis
- `lib/screens` → ana sayfa, detay ve sepet ekranları
- `lib/widgets` → ürün kartı, banner, sepet butonu
- `lib/theme` → renkler ve tema
- `assets/data/products.json` → ürün verileri
- `assets/images` → ürün resimleri

Ürün resimlerini DummyJSON'dan aldım.
