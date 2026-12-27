# Flutter Supabase Auth

Flutter ve Supabase Auth ile e-posta/şifre kayıt ve giriş ekranı. Siyah beyaz, açık ve koyu temalı.

<!-- Ekran görüntülerini screenshots/ klasörüne koyup buraya ekle -->

## Özellikler

- E-posta ve şifre ile kayıt ve giriş
- Açık / koyu tema
- Form doğrulama ve şifre göster / gizle
- İstek sürerken butonun kilitlenmesi

## Kurulum

Flutter 3.35 veya üstü ve bir Supabase projesi gerekir.

1. Platform klasörlerini oluştur ve paketleri indir:

   ```bash
   flutter create --project-name flutter_supabase_auth .
   rm test/widget_test.dart   # şablon testi bu projeye uymaz
   flutter pub get
   ```

2. Supabase panelinde e-posta ile girişi ve e-posta doğrulamasını aç, en az şifre uzunluğunu 8 yap.

3. Android sürüm derlemesi için `android/app/src/main/AndroidManifest.xml` dosyasına ekle:

   ```xml
   <uses-permission android:name="android.permission.INTERNET"/>
   ```

4. Çalıştır:

   ```bash
   flutter run --dart-define=SUPABASE_URL=<proje-url> --dart-define=SUPABASE_KEY=<publishable-anahtar>
   ```

`service_role` veya secret anahtarı uygulamada kullanma.

## Testler

```bash
flutter test
```

## Yapılacaklar

- [ ] Giriş sonrası ana sayfa ve çıkış
- [ ] Şifremi unuttum
- [ ] Tema seçimini saklama
