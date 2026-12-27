import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../utils/validators.dart';
import '../widgets/form_parts.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  String _email = "";
  String _sifre = "";
  bool passwordVisible = true; // true: şifre gizli
  bool _yukleniyor = false;

  Future<void> _kayitOl() async {
    if (_yukleniyor || !_formKey.currentState!.validate()) return;
    setState(() => _yukleniyor = true);

    try {
      final response = await Supabase.instance.client.auth.signUp(
        email: _email.trim(),
        password: _sifre,
      );

      if (!mounted) return;
      if (response.user != null) {
        TextInput.finishAutofillContext();
        _formKey.currentState!.reset(); // şifreler ekranda kalmasın
        _email = "";
        _sifre = "";
        mesajGoster(context, "Kayıt Başarılı.");
      }
    } catch (_) {
      // Hata ayrıntısı kullanıcıya gösterilmez
      if (mounted) mesajGoster(context, "Kayıt başarısız!");
    } finally {
      if (mounted) setState(() => _yukleniyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: FormDuzeni(
        children: [
          Alan(
            baslik: "e-posta",
            child: TextFormField(
              decoration: const InputDecoration(hintText: "Örnek@mail.com"),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              autocorrect: false,
              enableSuggestions: false,
              onChanged: (value) => _email = value,
              validator: emailDogrula,
            ),
          ),
          Alan(
            baslik: "Şifre",
            child: TextFormField(
              obscureText: passwordVisible,
              autocorrect: false,
              enableSuggestions: false,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.newPassword],
              decoration: InputDecoration(
                hintText: "Şifre",
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      passwordVisible = !passwordVisible;
                    });
                  },
                  icon: Icon(
                    passwordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
              onChanged: (value) => _sifre = value,
              validator: sifreDogrula,
            ),
          ),
          Alan(
            baslik: "Şifre Tekrar",
            child: TextFormField(
              obscureText: passwordVisible,
              autocorrect: false,
              enableSuggestions: false,
              autofillHints: const [AutofillHints.newPassword],
              decoration: const InputDecoration(hintText: "Şifre Tekrar"),
              onFieldSubmitted: (_) => _kayitOl(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Şifre boş olamaz";
                }
                if (value != _sifre) {
                  return "Şifreler aynı olmalı";
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 8),
          GonderButonu(
            yazi: "Kayıt Ol",
            yukleniyor: _yukleniyor,
            onPressed: _kayitOl,
          ),
        ],
      ),
    );
  }
}
