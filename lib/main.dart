import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vyoma/core/services/api_services.dart';
import 'package:vyoma/features/auth/pages/auth_wrapper.dart';
import 'package:vyoma/features/auth/providers/auth_labels_provider.dart';
import 'package:vyoma/features/auth/providers/auth_provider.dart';
import 'package:vyoma/features/home/screens/account/providers/app_reset_provider.dart';
import 'package:vyoma/features/home/screens/account/providers/id_card_transfer_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_by_id_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_deletion_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/articles_by_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/channel_analytics_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/latest_article_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/notification_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/search_results_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_upload_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/delta_to_html_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/html_to_delta_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/providers.dart';
import 'package:vyoma/features/home/providers/bottom_navigation_provider.dart';
import 'package:vyoma/features/home/providers/net_conn_validator_provider.dart';
import 'package:vyoma/features/local_storage/articles/providers/article_store_provider.dart';
import 'package:vyoma/features/local_storage/local_storage_services.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';
import 'package:vyoma/features/onboard/providers/onboard_wrapper_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await Supabase.initialize(
    url: ApiServices.supabaseBaseUrl!,
    anonKey: ApiServices.supabaseAnonKey!,
  );
  await Hive.initFlutter();
  await LocalStorageServices.initHiveBoxes();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Auth Wrapper Provider
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        // Onboarding Wrapper Provider
        ChangeNotifierProvider(create: (context) => OnboardWrapperProvider()),
        // Account Details mgmt Provider
        ChangeNotifierProvider(create: (context) => AccDetailsMgmtProvider()),
        // Auth Labels Provider
        ChangeNotifierProvider(create: (context) => AuthLabelsProvider()),
        // Article By Id Provider
        ChangeNotifierProvider(create: (context) => ArticleByIdProvider()),
        // Your Articles Provider
        ChangeNotifierProvider(create: (context) => ArticlesByFilterProvider()),
        // Latest Article Provider
        ChangeNotifierProvider(create: (context) => LatestArticleProvider()),
        // Article Upload Provider
        ChangeNotifierProvider(create: (context) => ArticleUploadProvider()),
        // Search Results Provider
        ChangeNotifierProvider(create: (context) => SearchResultsProvider()),
        // Article Filter Provider
        ChangeNotifierProvider(create: (context) => ArticleFilterProvider()),
        // keyboard visibility provider
        ChangeNotifierProvider(create: (context) => ToolbarFocusProvider()),
        // HTML to Delta Provider
        ChangeNotifierProvider(create: (context) => HtmlToDeltaProvider()),
        // Delta to HTML Provider
        ChangeNotifierProvider(create: (context) => DeltaToHtmlProvider()),
        // article provider
        ChangeNotifierProvider(create: (context) => ArticleContentProvider()),
        // bottom navigation provider
        ChangeNotifierProvider(create: (context) => BottomNavigationProvider()),
        // notification filter provider
        ChangeNotifierProvider(
          create: (context) => NotificationFilterProvider(),
        ),
        // Internet Connection Validator Provider
        ChangeNotifierProvider(create: (context) => NetConnValidatorProvider()),
        // Article Deletion Provider
        ChangeNotifierProvider(create: (context) => ArticleDeletionProvider()),
        // Id Card Transfer Provider
        ChangeNotifierProvider(create: (context) => IdCardTransferProvider()),
        // Article Store Provider
        ChangeNotifierProvider(create: (context) => ArticleStoreProvider()),
        // Channel Analytics Provider
        ChangeNotifierProvider(create: (context) => ChannelAnalyticsProvider()),
        // App Reset Provider
        ChangeNotifierProvider(create: (context) => AppResetProvider()),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          FlutterQuillLocalizations.delegate,
        ],
        debugShowCheckedModeBanner: false,
        title: 'Vyoma',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          scaffoldBackgroundColor: Colors.white,
          highlightColor: Colors.black,
          textTheme: TextTheme(
            headlineLarge: TextStyle(
              color: Colors.black,
              fontSize: 25,
              fontFamily: "Mukta",
              fontWeight: FontWeight.w600,
            ),
            headlineMedium: TextStyle(
              color: Colors.black,
              fontSize: 10,
              fontFamily: "SpaceGrotesk",
              fontWeight: FontWeight.w500,
            ),
            headlineSmall: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontFamily: "SpaceGrotesk",
              fontWeight: FontWeight.w500,
            ),
            titleSmall: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.black87,
              fontFamily: 'sans-serif',
            ),
            titleMedium: TextStyle(
              fontFamily: "Mukta",
              fontWeight: FontWeight.w600,
              fontSize: 35,
            ),
            labelSmall: TextStyle(
              fontFamily: "Alexandria",
              fontWeight: FontWeight.w300,
              fontSize: 16,
            ),
            labelMedium: TextStyle(
              fontFamily: "Mukta",
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
              fontSize: 20,
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 10),
            labelStyle: TextStyle(color: Colors.grey.shade700),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.blueGrey, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.black, width: 2),
            ),
          ),
          snackBarTheme: SnackBarThemeData(
            backgroundColor: Color(0xFFFAF9F6),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.black, width: 2.5),
            ),
            elevation: 0,
          ),
          dividerTheme: DividerThemeData(color: Colors.black),
          useMaterial3: true,
        ),
        home: AuthWrapper(),
        // home: NetConnError(),
        // home: Home(),
      ),
    );
  }
}
