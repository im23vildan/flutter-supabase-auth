import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../utils/validators.dart';
import '../widgets/form_parts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String _email = "";
  String _sifreGiris = "";
  bool passwordVisible = true; // true: şifre gizli
  bool _yukleniyor = false;

  Future<void> _girisYap() async {
    if (_yukleniyor || !_formKey.currentState!.validate()) return;
    setState(() => _yukleniyor = true);

    try {
      final auth = await Supabase.instance.client.auth.signInWithPassword(
        email: _email.trim(),
        password: _sifreGiris,
      );

      if (!mounted) return;
      if (auth.session != null) {
        TextInput.finishAutofillContext();
        mesajGoster(context, "Giriş başarılı!");
      } else {
        mesajGoster(context, "Giriş başarısız!");
      }
    } catch (_) {
      if (mounted) mesajGoster(context, "Giriş başarısız!");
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
              validator: emailDogrula,
              onChanged: (value) => _email = value,
            ),
          ),
          Alan(
            baslik: "Şifre",
            child: TextFormField(
              obscureText: passwordVisible,
              autocorrect: false,
              enableSuggestions: false,
              autofillHints: const [AutofillHints.password],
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
              onChanged: (value) => _sifreGiris = value,
              onFieldSubmitted: (_) => _girisYap(),
              // Girişte yalnızca boşluk kontrolü: eski şifreler çalışmaya devam eder
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Şifre boş olamaz";
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 8),
          GonderButonu(
            yazi: "Giriş Yap",
            yukleniyor: _yukleniyor,
            onPressed: _girisYap,
          ),
        ],
      ),
    );
  }
}
