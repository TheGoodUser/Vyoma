import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vyoma/app.dart';
import 'package:vyoma/core/services/api_services.dart';
import 'package:vyoma/features/local_storage/local_storage_services.dart';
import 'package:vyoma/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.android);
  FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);
  await dotenv.load(fileName: '.env');
  await Supabase.initialize(
    url: ApiServices.supabaseBaseUrl!,
    anonKey: ApiServices.supabaseAnonKey!,
  );
  await Hive.initFlutter();
  await LocalStorageServices.initHiveBoxes();
  runApp(const App());
}
