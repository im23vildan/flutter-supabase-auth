String? emailDogrula(String? value) {
  final email = value?.trim() ?? "";
  if (email.isEmpty) return "e-posta boş olamaz";
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return "Geçerli bir mail giriniz";
  }
  return null;
}

// Yalnızca kayıtta kullanılır
String? sifreDogrula(String? value) {
  if (value == null || value.isEmpty) {
    return "Şifre boş olamaz";
  }
  if (value.length < 8) {
    return "en az 8 haneli olmalı";
  }
  if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
    return "en az 1 özel karakter olmalı";
  }
  return null;
}
