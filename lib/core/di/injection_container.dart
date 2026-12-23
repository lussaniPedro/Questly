import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/remote/supabase_service.dart';

class InjectionContainer {
  static SupabaseClient get supabase => SupabaseService.client;
}