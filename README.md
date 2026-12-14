# Mini Katalog Uygulaması

Flutter Günlük Eğitim kapsamında geliştirilmiş; ürünleri listeleyen, ürün detayını gösteren ve basit bir sepet simülasyonu içeren mobil katalog uygulaması.

## Kısa Açıklama

- **Ana sayfa:** arama kutusu, banner ve `GridView` ile ürün kartları
- **Ürün detayı:** görsel, açıklama, özellikler ve "Sepete Ekle" butonu
- **Sepet:** `ListView.builder` ile sepetteki ürünler, ürün çıkarma ve "Siparişi Tamamla" (simülasyon)

Ekstra paket kullanılmamıştır; yalnızca `material.dart` kullanılmıştır.

## Kullanılan Flutter Sürümü

- Flutter **3.50.1** (stable)
- Dart **3.14.0**

## Proje Klasör Yapısı

```
lib/
├── main.dart                     # Uygulama girişi, tema ve route'lar
├── routes.dart                   # Named route sabitleri
├── models/product.dart           # Ürün modeli (fromJson / toJson)
├── data/product_repository.dart  # JSON verisini asset'ten okur
├── state/cart.dart               # Sepet durumu
├── theme/app_theme.dart          # Uygulama teması
├── screens/
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
└── widgets/
    ├── product_card.dart
    ├── product_image.dart
    └── cart_button.dart
assets/
├── data/products.json            # Ürün verisi
└── images/banner_placeholder.png
```

## Çalıştırma Adımları

1. Flutter SDK'yı kurun: <https://docs.flutter.dev/get-started/install>
2. Depoyu klonlayın:
   ```bash
   git clone https://github.com/omerrbay/mini_katalog.git
   cd mini_katalog
   ```
3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Android emülatörü açın veya cihaz bağlayın, ardından çalıştırın:
   ```bash
   flutter run
   ```

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet | Boş Sepet |
| --- | --- | --- | --- |
| ![Ana sayfa](screenshots/home.jpg) | ![Detay](screenshots/detail.jpg) | ![Sepet](screenshots/cart.jpg) | ![Boş sepet](screenshots/cart_empty.jpg) |

## Veri Kaynağı

- Banner: <https://wantapi.com/assets/banner.png>
- Ürün verileri: <https://wantapi.com/products.php> (yanıt `assets/data/products.json` dosyasına kaydedilmiştir)

Bu kaynaklar yalnızca **eğitim ve demo amaçlıdır**; gerçek bir e-ticaret altyapısını temsil etmez.
