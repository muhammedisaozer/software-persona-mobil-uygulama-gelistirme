# Software Persona Mobil Uygulama Geliştirme

### Mini Katalog – Spor Mağazası

Flutter ile geliştirilmiş, spor ürünleri ve ayakkabılar için basit bir **katalog uygulaması**.
Kullanıcı ürünleri listeleyip arayabilir, kategoriye göre filtreleyebilir, ürün detayını
görebilir ve ürünleri sepete ekleyebilir (sepet ve sipariş bir **simülasyondur**, gerçek ödeme yoktur).

Bu proje, *Flutter Günlük Eğitim – Mini Katalog Uygulaması* yönergesi kapsamında hazırlanmıştır.

## Kullanılan Sürümler

| Araç    | Sürüm  |
|---------|--------|
| Flutter | 3.50.1 (stable) |
| Dart    | 3.14.0 |

Ekstra paket kullanılmamıştır; yalnızca `material.dart` ve Flutter SDK'nın kendi kütüphaneleri kullanılmıştır.

## Özellikler

- **Ana sayfa:** arama çubuğu, kampanya afişi, kategori filtresi (Tümü / Ayakkabı / Top / Ekipman) ve `GridView` ile ürün kartları
- **Ürün detayı:** büyük görsel, açıklama, stok durumu, özellik kutucukları ve "Sepete Ekle" butonu
- **Sepet:** `ListView.builder` ile ürün listesi, adet artırma/azaltma, toplam tutar, sipariş simülasyonu ve boş sepet ekranı
- **Navigasyon:** Named Routes (`/`, `/detail`, `/cart`) ve Route Arguments ile ürün aktarımı
- **Veri:** `assets/data/products.json` dosyasından okunan JSON verisi, `Product.fromJson` / `toJson` model sınıfı
- **State:** `StatefulWidget` + `setState` ile sepet rozetinin ve listelerin güncellenmesi

## Ekran Görüntüleri

Android Emulator (Pixel, Android 16) üzerinde alınmıştır.

| Ana Sayfa | Ürün Detayı | Sepet |
|-----------|-------------|-------|
| ![Ana sayfa](screenshots/1_ana_sayfa.jpg) | ![Ürün detayı](screenshots/2_urun_detay.jpg) | ![Sepet](screenshots/3_sepet.jpg) |

| Sipariş Onayı | Boş Sepet |
|---------------|-----------|
| ![Sipariş onayı](screenshots/4_siparis.jpg) | ![Boş sepet](screenshots/5_bos_sepet.jpg) |

## Çalıştırma Adımları

1. Flutter SDK'nın kurulu olduğundan emin olun:
   ```bash
   flutter --version
   ```
2. Projeyi klonlayın ve klasöre girin:
   ```bash
   git clone https://github.com/muhammedisaozer/software-persona-mobil-uygulama-gelistirme.git
   cd software-persona-mobil-uygulama-gelistirme
   ```
3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Bir emülatör veya cihaz bağlayıp uygulamayı çalıştırın:
   ```bash
   flutter run
   ```
   Tarayıcıda denemek için: `flutter run -d chrome`
5. (İsteğe bağlı) Testleri çalıştırın:
   ```bash
   flutter test
   ```

## Proje Yapısı

```
lib/
├── main.dart                  # Uygulama girişi, tema ve route tanımları
├── routes.dart                # Sayfa (route) adları
├── data/
│   └── product_service.dart   # JSON dosyasından ürünleri okur
├── models/
│   ├── product.dart           # Ürün modeli (fromJson / toJson)
│   └── cart.dart              # Sepet simülasyonu
├── screens/
│   ├── home_screen.dart       # Ana sayfa
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
├── theme/
│   └── app_theme.dart         # Renkler, tema, fiyat formatı
└── widgets/
    ├── product_card.dart
    ├── promo_banner.dart
    └── cart_button.dart
assets/
├── data/products.json         # 16 ürünlük demo veri
└── images/                    # Ürün görselleri
```

## Veri Kaynağı

Ürün görselleri eğitim ve demo amaçlı olarak [DummyJSON](https://dummyjson.com/products)
kaynağından alınmıştır. Ürün adları, açıklamalar ve fiyatlar örnek amaçlıdır ve gerçek bir
e-ticaret altyapısını temsil etmez.
