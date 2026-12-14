# Mini Katalog Uygulaması

Flutter Günlük Eğitim kapsamında geliştirilmiş, ürünleri listeleyen, detayını gösteren ve basit bir sepet simülasyonu içeren mobil katalog uygulaması.

## Kısa Açıklama

- **Ana sayfa:** başlık, arama kutusu, banner, kategori filtreleri ve `GridView` ile ürün kartları
- **Ürün detayı:** büyük görsel, açıklama, özellikler ve "Sepete Ekle" butonu
- **Sepet:** `ListView.builder` ile ürün listesi, adet artırma/azaltma, toplam tutar, boş sepet ekranı ve sipariş onayı (simülasyon)

Ekstra paket kullanılmamıştır; yalnızca `material.dart` ve Flutter SDK'nın kendi sınıfları kullanılmıştır.

## Kullanılan Flutter Sürümü

- Flutter **3.50.1** (stable kanal)
- Dart **3.14.0**

> Not: Flutter 3.47 ile `package:flutter/material.dart` "deprecated" olarak işaretlenmiştir (yerine `material_ui` paketi önerilir). Eğitim yönergesi ekstra paket kullanımına izin vermediği için proje `material.dart` ile yazılmıştır; `flutter analyze` yalnızca bu konuda bilgi (info) mesajı verir, uygulama sorunsuz çalışır.

## Kullanılan Konular

| Konu | Nerede |
| --- | --- |
| Stateless / Stateful widget | `HomeScreen` (Stateful), `ProductCard`, `CartScreen` (Stateless) |
| Model sınıfı, `fromJson` / `toJson` | `lib/models/product.dart` |
| JSON simülasyonu (asset'ten okuma) | `lib/data/product_repository.dart`, `assets/data/products.json` |
| Named Routes + Route Arguments | `lib/main.dart` (`onGenerateRoute`), `lib/routes.dart` |
| `Navigator.pushNamed` / `pop` | Ana sayfa → detay, detay → sepet |
| `GridView.builder` | Ana sayfadaki ürün kartları |
| `ListView.builder` | Sepet sayfası |
| `Image.asset` / `Image.network` | Banner (asset yedekli), ürün görselleri |
| Arama ve filtreleme | Ana sayfadaki arama kutusu ve kategori çipleri |
| Basit state güncelleme | `lib/state/cart.dart` (`ChangeNotifier` + `ListenableBuilder`) |
| Tema | `lib/theme/app_theme.dart` |

## Proje Klasör Yapısı

```
lib/
├── main.dart                 # Uygulama girişi, MaterialApp ve route'lar
├── routes.dart               # Named route sabitleri
├── models/product.dart       # Ürün modeli (fromJson / toJson)
├── data/product_repository.dart  # JSON'u asset'ten okuyan katman
├── state/cart.dart           # Sepet durumu
├── theme/app_theme.dart      # Uygulama teması
├── screens/
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
└── widgets/
    ├── product_card.dart
    ├── product_image.dart
    └── cart_button.dart
assets/
├── data/products.json        # Ürün verisi (wantapi.com/products.php)
└── images/banner_placeholder.png
test/app_test.dart            # Model ve sepet testleri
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
4. Bir emülatör açın veya cihaz bağlayın, ardından çalıştırın:
   ```bash
   flutter run
   ```
   Tarayıcıda denemek için: `flutter run -d chrome`
5. Testleri çalıştırmak için:
   ```bash
   flutter test
   ```

> Not: Ürün görselleri ve banner internetten yüklenir. İnternet yoksa banner için `assets/images/banner_placeholder.png` gösterilir. Android için gerekli internet izni `android/app/src/main/AndroidManifest.xml` dosyasına eklenmiştir. Web'de görseller CORS kısıtına takılmasın diye `Image.network` içinde `webHtmlElementStrategy: WebHtmlElementStrategy.fallback` kullanılmıştır.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet | Boş Sepet |
| --- | --- | --- | --- |
| ![Ana sayfa](screenshots/home.jpg) | ![Detay](screenshots/detail.jpg) | ![Sepet](screenshots/cart.jpg) | ![Boş sepet](screenshots/cart_empty.jpg) |

## Veri Kaynağı

- Banner: <https://wantapi.com/assets/banner.png>
- Ürün verileri: <https://wantapi.com/products.php>

Bu kaynaklar yalnızca **eğitim ve demo amaçlıdır**; gerçek bir e-ticaret altyapısını temsil etmez.
