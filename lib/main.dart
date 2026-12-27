import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'screens/auth_tabs.dart';

const String _url = String.fromEnvironment('SUPABASE_URL');
const String _anahtar = String.fromEnvironment('SUPABASE_KEY');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (_url.isEmpty || _anahtar.isEmpty) {
    throw StateError('SUPABASE_URL ve SUPABASE_KEY --dart-define ile verilmeli.');
  }
  await Supabase.initialize(url: _url, publishableKey: _anahtar);
  runApp(const MainTabs());
}
