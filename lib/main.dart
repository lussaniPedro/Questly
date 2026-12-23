import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/constants/supabase_config.dart';
import 'core/services/remote/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  await SupabaseService.initialize(
    url: SupabaseConfig.url,
    key: SupabaseConfig.key,
  );

  runApp(const QuestlyApp());
}

class QuestlyApp extends StatelessWidget {
  const QuestlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Text('Questly conectado'),
        ),
      ),
    );
  }
}