import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vyoma/core/services/api_services.dart';
import 'package:vyoma/features/auth/pages/auth_wrapper.dart';
import 'package:vyoma/features/auth/providers/auth_labels_provider.dart';
import 'package:vyoma/features/auth/providers/auth_provider.dart';
import 'package:vyoma/features/home/pages/account/providers/app_reset_provider.dart';
import 'package:vyoma/features/home/pages/dashboard/providers/article_by_id_provider.dart';
import 'package:vyoma/features/home/pages/dashboard/providers/article_deletion_provider.dart';
import 'package:vyoma/features/home/pages/dashboard/providers/article_filter_provider.dart';
import 'package:vyoma/features/home/pages/dashboard/providers/articles_by_filter_provider.dart';
import 'package:vyoma/features/home/pages/dashboard/providers/latest_article_provider.dart';
import 'package:vyoma/features/home/pages/dashboard/providers/notification_filter_provider.dart';
import 'package:vyoma/features/home/pages/dashboard/providers/search_results_provider.dart';
import 'package:vyoma/features/home/pages/editor/providers/article_upload_provider.dart';
import 'package:vyoma/features/home/pages/editor/providers/delta_to_html_provider.dart';
import 'package:vyoma/features/home/pages/editor/providers/html_to_delta_provider.dart';
import 'package:vyoma/features/home/pages/editor/providers/providers.dart';
import 'package:vyoma/features/home/providers/bottom_navigation_provider.dart';
import 'package:vyoma/features/home/providers/net_conn_validator_provider.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';
import 'package:vyoma/features/onboard/providers/onboard_wrapper_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await Supabase.initialize(
    url: ApiServices.supabaseBaseUrl!,
    anonKey: ApiServices.supabaseAnonKey!,
  );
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

final Map<String, dynamic> _articleObj = {
  "id": "8f735052-003b-41e9-a9fc-e39295b8fc07",
  "title":
      "24 शिक्षकों को शिक्षादूत, ज्ञानदीप और उत्कृष्ट शिक्षक अलंकरण से किया गया सम्मानित",
  "author": "नवीन मोरला",
  "readTime": 6,
  "content": [
    "<div><b>शिक्षकों की मेहनत और प्रेरणा से ही देश और समाज का निर्माण होता है - संबित मिश्रा</b></div>",
    "<a href=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEiVXwHU38cO727lQSiF1OEeby9eJlvUPnxB4Z0ZKrpuZ5ILCYzOD1GJQabGKck84wO6Jx7yt59knEJNLJNpKGN3KWmFOqP8oe_w6azVhAwNMxZzcudnOJm2I_xpcLpfjq_oVuVt5TQOuHQN0jx9E8KQduQYRQP5KGoZFw3hnowiTDn7T-LjH2u20ewg7kZN/s1280/1001101872.jpg\"><img src=\"https://jwwohqsfxdgkzyrddtjv.supabase.co/storage/v1/object/public/article_images/8f735052-003b-41e9-a9fc-e39295b8fc07/content/wm_img1.jpg\"/></a>",
    "<div><b>बीजापुर</b> - ज्ञान, संस्कार और मूल्य इन तीन स्तंभों पर टिका है समाज का आधार और इन स्तंभों को मजबूती देने का काम करते हैं हमारे शिक्षक। शिक्षक दिवस के अवसर पर बीजापुर जिले में आयोजित मुख्यमंत्री शिक्षा गौरव अलंकरण समारोह में यही भाव हर ओर झलकता नजर आया। कन्या पोटा केबिन ऑडिटोरियम में हुए इस गरिमामय आयोजन में 24 शिक्षकों को सम्मानित किया गया। जब इन शिक्षकों को मंच पर बुलाया गया तो पूरा ऑडिटोरियम तालियों की गड़गड़ाहट से गूंज उठा।</div>",
    "<div>समारोह में कलेक्टर मिश्रा ने अपने संबोधन में कहा \"शिक्षक केवल किताबें नहीं पढ़ाते, वे भविष्य गढ़ते हैं। विद्यार्थियों के व्यक्तित्व विकास में उनकी भूमिका अतुलनीय है। आज जिन शिक्षकों को सम्मानित किया गया है, वे हमारे समाज की असली धरोहर हैं।\"</div>",
    "<div>समारोह का एक विशेष आकर्षण रहा 25 सेवानिवृत्त शिक्षकों का सम्मान। उन्हें शाल और श्रीफल अर्पित कर समाज के प्रति उनके योगदान को नमन किया गया। समारोह में वक्ताओं ने कहा कि शिक्षा सेवा केवल नौकरी नहीं, बल्कि समाज के उत्थान की तपस्या है।</div>",
    "<div><b>गौरव का पल, पुरस्कार प्राप्त शिक्षक</b></div>",
    "<div><b>शिक्षादूत सम्मान -</b>आत्माराम कुंजाम, राजेंद्र ठाकुर, नमिता झाड़ी (बीजापुर ब्लॉक), होतीलाल धानका, कमलेश शोरी, सीमा वर्मा (भैरमगढ़ ब्लॉक), जमुना संगम, दिलीप तेलम, काका गणपत (उसूर ब्लॉक), निरोजा कन्नूर, समैया गुरला, कुमार श्रीशैलम (भोपालपटनम ब्लॉक)</div>",
    "<div><b>ज्ञानदीप सम्मान -</b>वीरेंद्र देवांगन, केदारनाथ देशमुख, अनिल कुमार जाटव</div>",
    "<div><b>उत्कृष्ट शिक्षक सम्मान -</b>गायत्री राणा, प्रमिला मोरला (बीजापुर ब्लॉक), प्रभा कुंजाम, ललित मरावी (भैरमगढ़ ब्लॉक), कुरसम बस्वैया, एल.एस. कश्यप (उसूर ब्लॉक), महबूबी खान, कावटी गोपाल (भोपालपटनम ब्लॉक)</div>",
    "<div><b>उत्कृष्ट प्राचार्य -</b>प्रभाकर राजा शर्मा (स्वामी आत्मानंद हिंदी माध्यम स्कूल)</div>",
    "<div><div>इस अवसर पर सीईओ जिला पंचायत नम्रता चौबे और भाजपा जिला अध्यक्ष घासीराम नाग ने कहा कि जिले के शिक्षकों ने शिक्षा की अलख जगाकर समाज को नई दिशा दी है। उनका योगदान केवल विद्यार्थियों के भविष्य और आने वाली पीढ़ियों के लिए भी प्रेरणा का स्रोत है।<div><br/><div>समारोह में कलेक्टर संबित मिश्रा, जिला पंचायत सीईओ नम्रता चौबे, भाजपा जिला अध्यक्ष घासीराम नाग सहित जनप्रतिनिधि और सैकड़ों छात्र-छात्राएँ बड़ी संख्या में उपस्थित रहे।<div><br/><div>यह आयोजन सम्मान से कहीं आगे बढ़कर शिक्षा के महत्व और शिक्षकों की भूमिका का संदेश देता है। जिन शिक्षकों को अलंकरण मिला, वे समाज में आदर्श बनकर दूसरों के लिए रास्ता दिखाएंगे। जब शिक्षक निष्ठा और समर्पण के साथ कार्य करते हैं, तो पूरे समाज में विश्वास, ऊर्जा और सकारात्मक बदलाव की धारा प्रवाहित होती है।</div></div></div></div></div></div>",
  ],
  "slug":
      "24-शिक्षकों-को-शिक्षादूत-ज्ञानदीप-और-उत्कृष्ट-शिक्षक-अलंकरण-से-किया-गया-सम्मानित",
  "publishedDate": "2025-09-06T00:00:00+05:30",
  "thumbnailImage":
      "https://jwwohqsfxdgkzyrddtjv.supabase.co/storage/v1/object/public/article_images/8f735052-003b-41e9-a9fc-e39295b8fc07/thumbnail/thumbnail.jpg",
  "authorImage":
      "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjq7NR4jxwMfpgbfcXYuUaEZOuAee5lA4-NZCByyQOdxtFXJXnSeQP31U6se1SgNPmL7ckbD-roRPxccmErHeQdcJM_qAVBTBTnSLbNLdIwjGFcrm5GBC4FqNFqrFbtPKmGw_lNAyGgO1YEua3fwlv7raUt4PDabNsdFFAa1p77dlWWOQ/w70/IMG_20241228_212111.jpg",
  "authorBio":
      "नवीन मोरला, चेरपल्ली (बीजापुर, छत्तीसगढ़) के उभरते पत्रकार हैं, जो ज़मीनी हकीकत और स्थानीय खबरों की सटीक कवरेज के लिए मशहूर हो रहे हैं। अपनी तर्कशैली और निष्पक्ष रिपोर्टिंग के लिए जाने जाते हैं।",
  "updatedAt": "2025-10-22T09:28:48.817382+05:30",
  "location": "बीजापुर",
  "category": "Opinion",
  "tags": [
    "शिक्षा",
    "शिक्षकों की गरिमावादी मेहनत",
    "बीजापुर",
    "शिक्षा प्रमुख",
    "संबित मिश्रा",
    "मुख्यमंत्री",
    "शिक्षक दिवस",
  ],
  "summaryByAI": [
    "शिक्षकों की गरिमावादी मेहनत और प्रेरणा से बीजापुर में निर्माण किया गया है",
    "शिक्षकों के अलंकरण समारोह में 24 शिक्षकों को सम्मानित किया गया।",
  ],
  "description":
      "शिक्षकों की मेहनत और प्रेरणा से बीजापुर में निर्माण किया गया है। जिन शिक्षकों को सम्मानित किया गया, वे समाज की असली धरोहर हैं।",
  "articleUrl":
      "/बीजापुर/Opinion/24-शिक्षकों-को-शिक्षादूत-ज्ञानदीप-और-उत्कृष्ट-शिक्षक-अलंकरण-से-किया-गया-सम्मानित",
  "views": 5,
  "isExclusive": true,
  "channelId": "f2814a5c-4feb-4338-ae4a-3fe42ee997cf",
};
