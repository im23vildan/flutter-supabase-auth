import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'login_page.dart';
import 'register_page.dart';

class MainTabs extends StatelessWidget {
  const MainTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: temaModu,
      builder: (context, mod, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: temaOlustur(Brightness.light),
        darkTheme: temaOlustur(Brightness.dark),
        themeMode: mod,
        home: DefaultTabController(
          length: 2,
          child: Builder(
            builder: (context) {
              final renkler = Theme.of(context).colorScheme;
              final koyu = Theme.of(context).brightness == Brightness.dark;

              return Scaffold(
                appBar: AppBar(
                  backgroundColor: renkler.surface,
                  foregroundColor: renkler.onSurface,
                  scrolledUnderElevation: 0,
                  centerTitle: true,
                  title: const Text(
                    "Hoş Geldiniz",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
                  ),
                  actions: [
                    IconButton(
                      tooltip: koyu ? "Açık tema" : "Koyu tema",
                      icon: Icon(koyu ? Icons.light_mode : Icons.dark_mode),
                      onPressed: () => temaModu.value =
                          koyu ? ThemeMode.light : ThemeMode.dark,
                    ),
                  ],
                  bottom: TabBar(
                    labelColor: renkler.onSurface,
                    unselectedLabelColor:
                        renkler.onSurface.withValues(alpha: 0.5),
                    indicatorColor: renkler.onSurface,
                    indicatorWeight: 3,
                    tabs: const [
                      Tab(text: "Kayıt Ol"),
                      Tab(text: "Giriş Yap"),
                    ],
                  ),
                ),
                body: const TabBarView(
                  children: [RegisterPage(), LoginPage()],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
