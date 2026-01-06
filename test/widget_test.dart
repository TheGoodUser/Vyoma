// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:developer';

import 'package:pretty_json/pretty_json.dart';

String generateDescription(List<String> content, {int maxLength = 160}) {
  StringBuffer buffer = StringBuffer();

  for (String fragment in content) {
    // 1. Skip images and empty breaks
    if (fragment.contains('<img') ||
        fragment.trim().isEmpty ||
        fragment == "<br>") {
      continue;
    }

    // 2. Strip HTML tags using Regex
    String cleanText = fragment.replaceAll(RegExp(r'<[^>]*>'), '').trim();

    if (cleanText.isNotEmpty) {
      buffer.write('$cleanText ');
    }

    // 3. Stop if we have enough text for 2-3 lines
    if (buffer.length >= maxLength) break;
  }

  String result = buffer.toString().trim();

  // 4. Add ellipsis if it's longer than our limit
  if (result.length > maxLength) {
    return '${result.substring(0, maxLength)}...';
  }

  return result;
}

void main() {
  final a = [
    "<strong>ग्रामीण बोले - पूर्व सरपंच और सचिव ने बना डाला कागजों में हैंडपंप, गांव में नहीं दिखा एक भी काम, पैसा गया कहां?</strong>",
    "<br>",
    "<br>",
    "<img src=\"https://jwwohqsfxdgkzyrddtjv.supabase.co/storage/v1/object/public/article_images/ebacb446-27a4-47b0-b2fb-e8350c5702ef/content/wm_img1.jpg\">",
    "<br>",
    "<br>",
    "<strong>बीजापुर</strong>",
    "- शासन-प्रशासन जहां सुदूर इलाकों तक विकास को लेकर गंभीर है, वहीं बीजापुर जिले की जनपद पंचायत उसूर के अंतर्गत आने वाली ग्राम पंचायत मुरकीनार में विकास के नाम पर भ्रष्टाचार का बड़ा खेल खुलकर सामने आया है।",
    "<br>",
    "<br>",
    "गांव के लोगों ने आरोप लगाया है कि पंचायत के खाते से 13 लाख 45 हजार रुपये हैंडपंप निर्माण, बोर खनन और हैंडपंप मरम्मत जैसे कार्यों के नाम पर खर्च दिखाए गए, लेकिन जमीनी हकीकत पूरी तरह अलग है।",
    "<quotes>कागजों में विकास, जमीन पर सन्नाटा</quotes>",
    "<br>",
    "ग्रामीणों ने बताया कि न तो कोई नया हैंडपंप लगा है और न किसी की मरम्मत हुई। इसके बावजूद पूर्व सरपंच नागेश अगनपल्ली और सचिव अम्बेलिका ठाकुर ने 15वें वित्त मद की राशि का आहरण कर पूरा पैसा हजम कर लिया।",
    "<quotes>ग्रामीणों ने बताया कि ऑनलाइन में हैंडपंपों के खनन और मरम्मत का पूरा ब्यौरा मौजूद है, बिल तैयार हुए, वेंडरों को भुगतान भी कर दिया गया लेकिन जब गांवों में जाकर जांच की गई तो कहीं कोई काम नजर नहीं आया।</quotes>",
    "<br>",
    "ग्राम पंचायत मुरकीनार के अंतर्गत पांच गांव आते हैं, जहां ग्रामीणों ने खुद पड़ताल की। उन्होंने पाया कि सभी काम सिर्फ कागजों में पूरे दिखाए गए हैं। ग्राम सभा में जब ग्रामीणों ने सचिव से सवाल किया तो उन्होंने कहा कि \"मुझे अभी तो याद नहीं, रजिस्टर देखकर बताऊंगी।\"",
    "<quotes>19 बार ट्रांजेक्शन, फिर भी काम गायब - जवाब कौन देगा?</quotes>",
    "<br>",
    "जानकारी के मुताबिक दिसंबर 2022 से अक्टूबर 2024 के बीच लगभग 19 से 20 बार वेंडर आकाश चवड़ा, एम. ड्रिलर्स, के.के.एस. कंस्ट्रक्शन और भवानी वेल्डिंग के खातों में लाखों रुपये ट्रांसफर किए गए।",
    "<br>",
    "<br>",
    "<img src=\"https://jwwohqsfxdgkzyrddtjv.supabase.co/storage/v1/object/public/article_details/2270a39e-9de4-479f-b903-6dad947e74a1/ebacb446-27a4-47b0-b2fb-e8350c5702ef/image/b009e0fe-ce90-4289-a5d7-22caf10b0697.png\">",
    "<br>",
    "<br>",
    "ऑनलाइन रिकॉर्ड में भुगतान साफ-साफ दिखाई दे रहा है, लेकिन कहां खर्च हुआ इसका कोई प्रमाण नहीं है। अब ग्रामीण पूछ रहे हैं अगर पैसा खर्च हुआ तो काम कहां गया? क्या पंचायत की योजनाएं अब सिर्फ फाइलों तक सीमित रह गई हैं?",
    "<br>",
    "<br>",
    "<br>",
    "इस संबंध में जनपद पंचायत उसूर के मुख्य कार्यपालन अधिकारी प्रभाकर कुमार चन्द्राकर ने बयान देने से मना करते हुए कहा कि आपके पास जो जानकारी है उसे दिजिए जांच कराकर बयान‌ दूंगा।",
    "<br>",
    "<br>",
    "ग्रामीणों ने जिला प्रशासन से निष्पक्ष जांच करते हुए दोषी पाए जाने पर पूर्व सरपंच और सचिव से राशि की वसूली कर सख्त कार्रवाई करने की मांग की गई है। ग्रामीणों का कहना है कि पंचायत का पैसा गांव के विकास के लिए था अगर उस धन का दुरुपयोग हुआ है, तो जिम्मेदारों पर कार्रवाई होनी चाहिए।",
  ];

  final String data = generateDescription(a);

  print(data);

}
