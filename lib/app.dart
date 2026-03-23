// standard package
import 'package:flutter/material.dart';
// external packages
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/themes/themes.dart';
// Wrapper
import 'package:vyoma/features/auth/pages/auth_wrapper.dart';
// Providers
import 'package:vyoma/features/auth/providers/providers.dart';
import 'package:vyoma/features/home/providers/providers.dart';
import 'package:vyoma/features/home/screens/account/providers/providers.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/providers.dart';
import 'package:vyoma/features/home/screens/editor/providers/providers.dart';
import 'package:vyoma/features/local_storage/articles/providers/article_store_provider.dart';
import 'package:vyoma/features/local_storage/onboard_status/providers/onboard_status_provider.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';
import 'package:vyoma/features/onboard/providers/onboard_wrapper_provider.dart';

class App extends StatelessWidget {
  const App({super.key});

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
        // Onboard Status Provider
        ChangeNotifierProvider(create: (context) => OnboardStatusProvider()),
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
        theme: Themes.theme,
        home: AuthWrapper(),
      ),
    );
  }
}
