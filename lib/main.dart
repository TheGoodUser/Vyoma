import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vyoma/app.dart';
import 'package:vyoma/core/services/api_services.dart';
import 'package:vyoma/features/local_storage/local_storage_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await Supabase.initialize(
    url: ApiServices.supabaseBaseUrl!,
    anonKey: ApiServices.supabaseAnonKey!,
  );
  await Hive.initFlutter();
  await LocalStorageServices.initHiveBoxes();
  runApp(const App());
}
