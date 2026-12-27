import 'package:flutter/material.dart';

void mesajGoster(BuildContext context, String mesaj) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(mesaj)));
}

// Ekranı ortalar, küçük ekranda ve klavye açıkken kaydırılabilir yapar
class FormDuzeni extends StatelessWidget {
  const FormDuzeni({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: AutofillGroup(
            // Başarısız denemede şifre yöneticisine kayıt önerilmez
            onDisposeAction: AutofillContextAction.cancel,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class Alan extends StatelessWidget {
  const Alan({super.key, required this.baslik, required this.child});

  final String baslik;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            baslik,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class GonderButonu extends StatelessWidget {
  const GonderButonu({
    super.key,
    required this.yazi,
    required this.yukleniyor,
    required this.onPressed,
  });

  final String yazi;
  final bool yukleniyor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      // İstek sürerken tekrar basılamaz
      onPressed: yukleniyor ? null : onPressed,
      child: yukleniyor
          ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            )
          : Text(yazi),
    );
  }
}
