/// Fiyatı "$1,099" biçiminde gösterir (paket kullanmadan basit biçimlendirme).
String formatPrice(double value) {
  final whole = value.round().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) buffer.write(',');
    buffer.write(whole[i]);
  }
  return '\$$buffer';
}

/// Teknik özellik anahtarlarını Türkçe etikete çevirir ("chip" -> "İşlemci").
String specLabel(String key) {
  const labels = {
    'chip': 'İşlemci',
    'material': 'Malzeme',
    'camera': 'Kamera',
    'display': 'Ekran',
    'battery': 'Pil',
    'id': 'Kimlik',
    'ports': 'Bağlantı',
    'weight': 'Ağırlık',
    'design': 'Tasarım',
    'colors': 'Renkler',
    'screen': 'Ekran',
    'pencil': 'Kalem',
    'connectivity': 'Bağlantı',
    'case': 'Kasa',
    'brightness': 'Parlaklık',
    'gps': 'GPS',
    'feature': 'Özellik',
    'carbon': 'Karbon',
    'os': 'İşletim Sistemi',
    'control': 'Kontrol',
    'audio': 'Ses',
    'driver': 'Sürücü',
    'cancellation': 'Gürültü Engelleme',
    'materials': 'Malzeme',
    'home': 'Ev',
    'sensing': 'Algılama',
    'size': 'Boyut',
  };
  return labels[key] ?? key;
}
