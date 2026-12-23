import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize({
    required String url,
    required String key,
  }) async {
    await Supabase.initialize(
      url: url,
      publishableKey: key,
    );
  }
}