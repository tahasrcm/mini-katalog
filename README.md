# Mini Katalog Uygulaması

Flutter ile geliştirilmiş basit bir ürün kataloğu uygulaması. Ürünler ızgara (GridView) halinde listelenir, arama ve kategoriye göre filtrelenebilir, ürün detayı ayrı bir sayfada gösterilir ve basit bir sepet simülasyonu bulunur.

> Mobil Uygulama Geliştirme (Flutter) eğitimi bitirme projesi.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet | Boş Sepet |
|:---:|:---:|:---:|:---:|
| ![Ana sayfa](screenshots/1-ana-sayfa.jpg) | ![Ürün detayı](screenshots/2-urun-detay.jpg) | ![Sepet](screenshots/3-sepet.jpg) | ![Boş sepet](screenshots/4-bos-sepet.jpg) |

## Özellikler

- **Ana sayfa:** arama kutusu, banner, kategori filtreleri (iPhone, Mac, iPad, Watch, Ses…) ve iki sütunlu ürün kartları (`GridView`)
- **Ürün detayı:** büyük görsel, fiyat, açıklama ve teknik özellikler; ürün, sayfaya **Route Arguments** ile gönderilir
- **Sepet (simülasyon):** sepete ekleme, adet artırma/azaltma, silme, toplam tutar ve sipariş tamamlama
- **Sepet rozeti:** AppBar'daki sepet ikonu, sepetteki ürün sayısını anlık gösterir (basit state güncelleme)

## Kullanılan Teknolojiler

- **Flutter** `3.50.2` (stable) · **Dart** `3.14.2`
- Yalnızca `material.dart`; **ekstra paket kullanılmamıştır**
- Veri: `assets/data/products.json` (JSON simülasyonu)

## Çalıştırma Adımları

1. [Flutter SDK](https://docs.flutter.dev/get-started/install)'yı kurun ve kurulumu kontrol edin:
   ```bash
   flutter doctor
   ```
2. Repoyu indirin ve proje klasörüne girin:
   ```bash
   git clone https://github.com/tahasrcm/mini-katalog.git
   cd mini-katalog
   ```
3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Uygulamayı çalıştırın:
   ```bash
   flutter run              # bağlı Android cihaz veya emülatörde
   flutter run -d chrome    # tarayıcıda
   ```
   > **Not:** Proje klasörünün yolunda Türkçe karakter (ş, ğ, ı…) varsa `flutter build web`, simge küçültme adımında hata verebilir. Bu durumda `--no-tree-shake-icons` parametresini ekleyin: `flutter build web --no-tree-shake-icons`
5. Testleri çalıştırmak için:
   ```bash
   flutter test
   ```

## Proje Yapısı

```
lib/
├── main.dart                      # MaterialApp, tema ve named route tanımları
├── models/
│   └── product.dart               # Product modeli (fromJson / toJson)
├── data/
│   └── product_repository.dart    # products.json dosyasını okuyan veri katmanı
├── state/
│   └── cart.dart                  # Sepet durumu (ChangeNotifier)
├── screens/
│   ├── home_screen.dart           # Ana sayfa: arama, banner, filtre, GridView
│   ├── product_detail_screen.dart # Ürün detayı (Route Arguments)
│   └── cart_screen.dart           # Sepet sayfası
├── widgets/
│   ├── product_card.dart          # Ürün kartı
│   └── cart_button.dart           # Rozetli sepet butonu
└── utils/
    └── format.dart                # Fiyat biçimlendirme, özellik etiketleri
assets/
├── data/products.json             # 20 ürünlük örnek veri
└── images/                        # Ürün görselleri ve banner
```

## Sayfa Geçişleri

| Route | Sayfa | Nasıl açılır |
|---|---|---|
| `/` | Ana sayfa | Uygulama açılışı |
| `/detail` | Ürün detayı | Ürün kartına dokunulunca, `Navigator.pushNamed(context, '/detail', arguments: product)` |
| `/cart` | Sepet | Sağ üstteki sepet ikonu |

## Veri Kaynağı

Ürün verileri ve görseller, yönergede belirtilen eğitim amaçlı [wantapi.com](https://wantapi.com/products.php) adresinden alınıp uygulamanın `assets` klasörüne eklenmiştir. Bu veriler gerçek bir e-ticaret altyapısını temsil etmez; ürün adları ve markalar sahiplerine aittir.
