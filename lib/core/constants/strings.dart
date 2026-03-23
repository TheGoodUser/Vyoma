import 'package:intl/intl.dart';
import 'package:vyoma/features/home/screens/editor/models/snack_bar_messages.dart';
import 'package:vyoma/features/home/screens/editor/services/get_file_extension.dart';
import 'package:vyoma/features/home/screens/editor/services/get_mime_type.dart';

class AppStrings {
  AppStrings._();

  /// hive boxes
  // saved articles storage
  static const String articleStore = "article_store";

  // saved users profile info
  static const String userProfileStore = "profile_store";

  // redirect URIs
  static const String redirectUri = "io.vyoma.news://login-callback/";

  // video pick file
  static const int maxSizeBytes = 50 * 1024 * 1024;

  // date and time
  // SAMPLE: 2025-09-06T00:00:00+05:30
  /// [dateParseFormat] only includes date, month and year
  static const String dateParseFormat = "yyyy-MM-dd";
  static const String dateFormat = "dd/MM/yyyy";

  /// [dateTimeParseFormat] only includes date, month, year, hours, minutes and meridiem
  static const String dateTimeParseFormat = "yyyy-MM-ddTHH:mm:ss";
  static const String dateTimeFormat = "dd/MM/yyyy hh:mm a";

  static final DateTime dateTimeInitial = DateFormat(
    dateFormat,
  ).parse("01/01/2000");

  /// [DEBUG] this [dateTimeFinal] can cause a small bug in future
  static final DateTime dateTimeFinal = DateTime.now();

  /// Strings
  /// [BoxTitle]
  static const categoryTitle = 'Story Category';
  static const authorTitle = 'Byline';
  static const dateTimeTitle = 'Dateline';
  static const titleTitle = 'Headline';
  static const bodyTitle = 'Your Story';
  static const coverImageTitle = 'Cover Image';
  static const exclusiveStoryTitle = 'Is This Exclusive?';
  static const locationTitle = 'Location';

  static const exclusiveStoryTag = "Exclusive Story";
  static const exclusiveStoryMessage = "Premium content for our daily readers";

  /// Warnings
  static const videoPlayerFallbackMessage = "Video Cannot be loaded";
  static const videoPlayerLoadingMessage = "Inserting video";
  static const thumbnailImageSelect = "Drop your images here";
  static const tinyTransparentPixel =
      'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8/5+hHgAHggJ/PchI7wAAAABJRU5ErkJggg==';

  /// SnackBar messages
  static final SnackBarMessages articleFailureLoading =
      SnackBarMessages.fromJson({
        "label": 'OH NO!',
        "message": "Failed to load your article",
        "actionButtonLabel": "Got it",
      });
  static final SnackBarMessages cannotEditAuthorInfo =
      SnackBarMessages.fromJson({
        "duration": const Duration(seconds: 2),
        "label": 'Info',
        "message": 'Cannot edit author info',
      });
  static final SnackBarMessages fileSizeTooBig = SnackBarMessages.fromJson({
    "duration": const Duration(seconds: 3),
    "label": 'Warning',
    "message": 'File size exceeds the 50MB limit',
  });

  static Map<String, dynamic> sampleArticle = {
    "id": "welcome-001",
    "title": "Start writing your first article",
    "author": "Vyoma Team",
    "readTime": 1,
    "content": [
      "<p>Welcome to the platform! Click the '+' button to start sharing your news with the world.<p>",
      "<p>You can add images, tags, and even use AI to summarize your content.<p>",
    ],
    "slug": "start-writing-your-first-article",
    "publishedDate": "2025-12-27T17:35:00Z",
    "thumbnailImage":
        "https://www.geaves.com/media/catalog/product/cache/43ceea50484a8b0adcb18d996a748113/3/1/31552_5.webp",
    "authorImage":
        "https://www.geaves.com/media/catalog/product/cache/43ceea50484a8b0adcb18d996a748113/3/1/31552_5.webp",
    "authorBio": "Your dedicated support team at Vyoma News.",
    "updatedAt": "2025-12-27T17:35:00Z",
    "location": "Global",
    "category": "Tutorial",
    "tags": ["Getting Started", "News", "Writing"],
    "summaryByAI": [
      "This is a placeholder to help you get started.",
      "Your future articles will appear here once published.",
    ],
    "description":
        "This is where your article summary will appear. Start writing to reach your audience!",
    "articleUrl": null,
    "views": 0,
    "isExclusive": false,
    "channelId": "12345",
  };

  static String quotesHtmlCode(String content) {
    return '<Quotes>$content</Quotes>';
  }

  static String htmlBody(String content) {
    return '''
  <!DOCTYPE html>
    <html lang="en">
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <style>
      @import url('https://fonts.googleapis.com/css2?family=Mukta:wght@200;300;400;500;600;700;800&family=Noto+Sans+Devanagari:wght@100..900&display=swap');
        body { 
          font-family: 'mukta', sans-serif; 
          margin: 0; padding: 16px; 
        }
        img { 
          max-width: 100%; 
          height: auto; 
          object-fit: contain;  /* Contains without cropping; use 'cover' if you want fill */
          display: block; 
          margin: 0 auto;  /* Centers images */
        }
        svg { 
          overflow: visible !important; 
        }  /* From before, for your quotes */
        /* Video styles: Responsive, contained, with controls */
        video { 
          max-width: 100%; 
          height: auto; 
          object-fit: contain;  /* Fits video inside bounds without cropping */
          display: block; 
          margin: 0 auto;  /* Centers videos */
          border-radius: 8px;  /* Optional: Rounded corners */
        }
        /* Audio styles: Full-width controls, no overflow */
        audio { 
          width: 100%; 
          max-width: 100%; 
          height: auto; 
          display: block; 
          margin: 10px auto;  /* Centers and adds vertical spacing */
        }
        /* Optional: For embedded iframes (e.g., YouTube from Quill) */
       iframe { 
        width: 100%; 
        height: 450px;  /* Fixed height for mobile */
        max-width: 100%;
        display: block; 
        margin: 16px 0;
        border-radius: 8px;
        border: none;
      }
      </style>
    </head>
    <body>
      $content
    </body>
    </html>
  ''';
  }

  static String videoUploadedPlayableMessage({required String videoSrc}) {
    final type = getMimeType(getFileExtension(videoSrc));
    return '''
      <video controls style=" max-width: 100%; height: auto;">
        <source src="$videoSrc" type="$type">
        Your video will be playable after upload.
      </video>
    ''';
  }
}
