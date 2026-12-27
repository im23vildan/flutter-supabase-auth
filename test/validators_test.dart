import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_supabase_auth/utils/validators.dart';

void main() {
  test('e-posta doğrulama', () {
    expect(emailDogrula(''), isNotNull);
    expect(emailDogrula('abc@'), isNotNull);
    expect(emailDogrula(' ali@mail.com '), isNull);
  });

  test('şifre doğrulama', () {
    expect(sifreDogrula(''), isNotNull);
    expect(sifreDogrula('Ab!1'), isNotNull);
    expect(sifreDogrula('abcdefgh'), isNotNull);
    expect(sifreDogrula('abcdefg!'), isNull);
  });
}
