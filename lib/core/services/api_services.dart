import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiServices {
  ApiServices._();

  static final String? supabaseBaseUrl = dotenv.env['SUPABASE_BASE_URL'];
  static final String? supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'];
}
