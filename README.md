# Flutter Supabase Auth

Flutter ve Supabase Auth ile e-posta/şifre kayıt ve giriş ekranı. Siyah beyaz, açık ve koyu temalı.

<img width="1080" height="2400" alt="Screenshot_1798448828" src="https://github.com/user-attachments/assets/d3b1561b-8aa3-4316-a7e6-d290383e75a2" />
<img width="1080" height="2400" alt="Screenshot_1798448824" src="https://github.com/user-attachments/assets/36de5a50-e91c-4278-8238-fb902c6e6d8a" />
<img width="1080" height="2400" alt="Screenshot_1798448819" src="https://github.com/user-attachments/assets/3c0f25c8-e4ac-40a5-beb6-2529a6488672" />
<img width="1080" height="2400" alt="Screenshot_1798448832" src="https://github.com/user-attachments/assets/febbbc0c-0bb0-4b89-81b7-dfd692db5e4d" />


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
   rm test/widget_test.dart   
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


## Testler

```bash
flutter test
```

## Yapılacaklar

- [ ] Giriş sonrası ana sayfa ve çıkış
- [ ] Şifremi unuttum
- [ ] Tema seçimini saklama
