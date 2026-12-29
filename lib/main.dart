import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/widget/onBording_screens/doc_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://bkvvyhnxhfcjbfztefgw.supabase.co',
    publishableKey: 'sb_publishable_2ZpioAIcyflAHou-ah5tTQ_RX6WD1oT',
  );
  runApp(DocApp());
}
