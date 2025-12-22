import 'package:intl/intl.dart';
import 'package:vyoma/features/home/editor/models/snack_bar_messages.dart';
import 'package:vyoma/features/home/editor/widgets/box_title.dart';

class AppStrings {
  AppStrings._();

  // redirect URIs
  static const String redirectUri = "io.vyoma.news://login-callback/";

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

  static String quotesHtmlCode(String content) {
    return '''
<div style="
  position: relative;
  border-radius: 14px;
  display: block;
  margin: 35px 16px;
  padding: 22px 24px;
">
  <svg
    style="
    display: block;
      position: absolute;
      inset: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
    "
    xmlns="http://www.w3.org/2000/svg"
  >
    <rect
      x="0.5"
      y="0.5"
      width="99%"
      height="99%"
      fill="none"
      stroke="#000000"
      stroke-width="1"
      stroke-dasharray="4 7"
      rx="6"
    />
  </svg>
  
  <svg
    width="108"
    height="112"
    viewBox="0 0 108 112"
    fill="none"
    xmlns="http://www.w3.org/2000/svg"
    style="
    display: block;
      height: 80px;
      width: auto;
      position: absolute;
      top: 0;
      left: 0;
      transform: translate(-25%, -50%);
    "
  >
    <rect x="0.29834" y="4.58081" width="106.728" height="106.73" fill="white"/>
    <mask id="path-2-outside-1_481_2367" maskUnits="userSpaceOnUse" x="18.2554" y="24.7166" width="71" height="56" fill="black">
      <rect fill="white" x="18.2554" y="24.7166" width="71" height="56"/>
      <path d="M73.3493 78.3166C68.6827 78.3166 64.816 76.7832 61.7493 73.7166C58.816 70.6499 57.3493 66.2499 57.3493 60.5165C57.3493 54.3832 59.0827 48.3165 62.5493 42.3166C66.1493 36.3165 71.1493 31.6499 77.5493 28.3165L82.1493 35.3165C75.216 40.1165 71.0827 46.1832 69.7493 53.5165C70.9493 52.9832 72.3493 52.7165 73.9493 52.7165C77.6827 52.7165 80.7493 53.9165 83.1493 56.3165C85.5493 58.7165 86.7493 61.7832 86.7493 65.5165C86.7493 69.2499 85.4827 72.3165 82.9493 74.7166C80.416 77.1166 77.216 78.3166 73.3493 78.3166ZM36.5493 78.3166C31.8827 78.3166 28.016 76.7832 24.9493 73.7166C22.016 70.6499 20.5493 66.2499 20.5493 60.5165C20.5493 54.3832 22.2827 48.3165 25.7493 42.3166C29.3493 36.3165 34.3493 31.6499 40.7493 28.3165L45.3493 35.3165C38.416 40.1165 34.2827 46.1832 32.9493 53.5165C34.1493 52.9832 35.5493 52.7165 37.1493 52.7165C40.8827 52.7165 43.9493 53.9165 46.3493 56.3165C48.7493 58.7165 49.9493 61.7832 49.9493 65.5165C49.9493 69.2499 48.6827 72.3165 46.1493 74.7166C43.616 77.1166 40.416 78.3166 36.5493 78.3166Z"/>
    </mask>
    <path d="M73.3493 78.3166C68.6827 78.3166 64.816 76.7832 61.7493 73.7166C58.816 70.6499 57.3493 66.2499 57.3493 60.5165C57.3493 54.3832 59.0827 48.3165 62.5493 42.3166C66.1493 36.3165 71.1493 31.6499 77.5493 28.3165L82.1493 35.3165C75.216 40.1165 71.0827 46.1832 69.7493 53.5165C70.9493 52.9832 72.3493 52.7165 73.9493 52.7165C77.6827 52.7165 80.7493 53.9165 83.1493 56.3165C85.5493 58.7165 86.7493 61.7832 86.7493 65.5165C86.7493 69.2499 85.4827 72.3165 82.9493 74.7166C80.416 77.1166 77.216 78.3166 73.3493 78.3166ZM36.5493 78.3166C31.8827 78.3166 28.016 76.7832 24.9493 73.7166C22.016 70.6499 20.5493 66.2499 20.5493 60.5165C20.5493 54.3832 22.2827 48.3165 25.7493 42.3166C29.3493 36.3165 34.3493 31.6499 40.7493 28.3165L45.3493 35.3165C38.416 40.1165 34.2827 46.1832 32.9493 53.5165C34.1493 52.9832 35.5493 52.7165 37.1493 52.7165C40.8827 52.7165 43.9493 53.9165 46.3493 56.3165C48.7493 58.7165 49.9493 61.7832 49.9493 65.5165C49.9493 69.2499 48.6827 72.3165 46.1493 74.7166C43.616 77.1166 40.416 78.3166 36.5493 78.3166Z" fill="#B00020"/>
    <path d="M61.7493 73.7166L60.304 75.099L60.3194 75.1151L60.3351 75.1308L61.7493 73.7166ZM62.5493 42.3166L60.8343 41.2876L60.8258 41.3017L60.8176 41.316L62.5493 42.3166ZM77.5493 28.3165L79.2207 27.2182L78.2283 25.7079L76.6255 26.5427L77.5493 28.3165ZM82.1493 35.3165L83.2877 36.9609L84.8929 35.8497L83.8207 34.2182L82.1493 35.3165ZM69.7493 53.5165L67.7816 53.1588L67.1049 56.8805L70.5616 55.3442L69.7493 53.5165ZM83.1493 56.3165L84.5635 54.9023L83.1493 56.3165ZM82.9493 74.7166L84.3248 76.1685L82.9493 74.7166ZM24.9493 73.7166L23.504 75.099L23.5194 75.1151L23.5351 75.1308L24.9493 73.7166ZM25.7493 42.3166L24.0343 41.2876L24.0258 41.3017L24.0176 41.316L25.7493 42.3166ZM40.7493 28.3165L42.4207 27.2182L41.4283 25.7079L39.8254 26.5427L40.7493 28.3165ZM45.3493 35.3165L46.4877 36.9609L48.0929 35.8497L47.0207 34.2182L45.3493 35.3165ZM32.9493 53.5165L30.9816 53.1588L30.3049 56.8805L33.7616 55.3442L32.9493 53.5165ZM46.3493 56.3165L47.7635 54.9023L46.3493 56.3165ZM46.1493 74.7166L47.5248 76.1685L46.1493 74.7166ZM73.3493 78.3166V76.3166C69.1685 76.3166 65.8247 74.9635 63.1635 72.3023L61.7493 73.7166L60.3351 75.1308C63.8072 78.6029 68.1968 80.3166 73.3493 80.3166V78.3166ZM61.7493 73.7166L63.1946 72.3341C60.7272 69.7545 59.3493 65.9195 59.3493 60.5165H57.3493H55.3493C55.3493 66.5803 56.9048 71.5452 60.304 75.099L61.7493 73.7166ZM57.3493 60.5165H59.3493C59.3493 54.7782 60.9669 49.0532 64.281 43.3171L62.5493 42.3166L60.8176 41.316C57.1984 47.5799 55.3493 53.9882 55.3493 60.5165H57.3493ZM62.5493 42.3166L64.2643 43.3455C67.6682 37.6723 72.3898 33.2588 78.4732 30.0904L77.5493 28.3165L76.6255 26.5427C69.9088 30.041 64.6304 34.9608 60.8343 41.2876L62.5493 42.3166ZM77.5493 28.3165L75.8779 29.4149L80.4779 36.4149L82.1493 35.3165L83.8207 34.2182L79.2207 27.2182L77.5493 28.3165ZM82.1493 35.3165L81.0109 33.6722C73.7039 38.7309 69.2226 45.2333 67.7816 53.1588L69.7493 53.5165L71.7171 53.8743C72.9427 47.1331 76.7281 41.5022 83.2877 36.9609L82.1493 35.3165ZM69.7493 53.5165L70.5616 55.3442C71.4564 54.9465 72.5694 54.7165 73.9493 54.7165V52.7165V50.7165C72.1292 50.7165 70.4422 51.02 68.937 51.6889L69.7493 53.5165ZM73.9493 52.7165V54.7165C77.2105 54.7165 79.7495 55.7451 81.7351 57.7308L83.1493 56.3165L84.5635 54.9023C81.7492 52.088 78.1548 50.7165 73.9493 50.7165V52.7165ZM83.1493 56.3165L81.7351 57.7308C83.7208 59.7164 84.7493 62.2554 84.7493 65.5165H86.7493H88.7493C88.7493 61.311 87.3779 57.7167 84.5635 54.9023L83.1493 56.3165ZM86.7493 65.5165H84.7493C84.7493 68.7435 83.6784 71.2708 81.5738 73.2646L82.9493 74.7166L84.3248 76.1685C87.2869 73.3623 88.7493 69.7562 88.7493 65.5165H86.7493ZM82.9493 74.7166L81.5738 73.2646C79.4534 75.2734 76.7644 76.3166 73.3493 76.3166V78.3166V80.3166C77.6676 80.3166 81.3785 78.9597 84.3248 76.1685L82.9493 74.7166ZM36.5493 78.3166V76.3166C32.3685 76.3166 29.0247 74.9635 26.3635 72.3023L24.9493 73.7166L23.5351 75.1308C27.0072 78.6029 31.3968 80.3166 36.5493 80.3166V78.3166ZM24.9493 73.7166L26.3946 72.3341C23.9272 69.7545 22.5493 65.9195 22.5493 60.5165H20.5493H18.5493C18.5493 66.5803 20.1048 71.5452 23.504 75.099L24.9493 73.7166ZM20.5493 60.5165H22.5493C22.5493 54.7782 24.1669 49.0532 27.481 43.3171L25.7493 42.3166L24.0176 41.316C20.3984 47.5799 18.5493 53.9882 18.5493 60.5165H20.5493ZM25.7493 42.3166L27.4643 43.3455C30.8682 37.6723 35.5898 33.2588 41.6732 30.0904L40.7493 28.3165L39.8254 26.5427C33.1088 30.041 27.8304 34.9608 24.0343 41.2876L25.7493 42.3166ZM40.7493 28.3165L39.0779 29.4149L43.6779 36.4149L45.3493 35.3165L47.0207 34.2182L42.4207 27.2182L40.7493 28.3165ZM45.3493 35.3165L44.2109 33.6722C36.9039 38.7309 32.4226 45.2333 30.9816 53.1588L32.9493 53.5165L34.9171 53.8743C36.1427 47.1331 39.9281 41.5022 46.4877 36.9609L45.3493 35.3165ZM32.9493 53.5165L33.7616 55.3442C34.6564 54.9465 35.7694 54.7165 37.1493 54.7165V52.7165V50.7165C35.3292 50.7165 33.6422 51.02 32.137 51.6889L32.9493 53.5165ZM37.1493 52.7165V54.7165C40.4105 54.7165 42.9494 55.7451 44.9351 57.7308L46.3493 56.3165L47.7635 54.9023C44.9492 52.088 41.3548 50.7165 37.1493 50.7165V52.7165ZM46.3493 56.3165L44.9351 57.7308C46.9208 59.7164 47.9493 62.2554 47.9493 65.5165H49.9493H51.9493C51.9493 61.311 50.5779 57.7167 47.7635 54.9023L46.3493 56.3165ZM49.9493 65.5165H47.9493C47.9493 68.7435 46.8784 71.2708 44.7738 73.2646L46.1493 74.7166L47.5248 76.1685C50.4869 73.3623 51.9493 69.7562 51.9493 65.5165H49.9493ZM46.1493 74.7166L44.7738 73.2646C42.6534 75.2734 39.9644 76.3166 36.5493 76.3166V78.3166V80.3166C40.8676 80.3166 44.5785 78.9597 47.5248 76.1685L46.1493 74.7166Z" fill="black" mask="url(#path-2-outside-1_481_2367)"/>
  </svg>

  <div style="
    position: relative;
    z-index: 10;
    display: flex;
    justify-content: center;
    align-items: center;
  ">
    <p style="
      font-size: 20px;
      line-height: 1.6;
      text-align: center;
      font-family: 'mukta', sans-serif;
      color: #333;
      word-wrap: break-word;
      white-space: normal;
    ">
      $content
    </p>
  </div>
</div>
  ''';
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

  static String videoUploadedPlayableMessage({String? videoSrc}) {
    return '''
    <div style="
      border: 2px dashed #3b82f6;
      border-radius: 12px;
      padding: 20px;
      margin: 16px 0;
      background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 100%);
      display: flex;
      align-items: center;
      gap: 12px;
    ">
      <div style="
        font-size: 32px;
        min-width: 40px;
        text-align: center;
      ">🎬</div>
      <div style="flex: 1;">
        <div style="
          font-weight: 600;
          color: #1e40af;
          font-size: 14px;
          margin-bottom: 4px;
        ">${videoSrc ?? 'VIDEO FILE'}</div>
        <div style="
          color: #3b82f6;
          font-size: 12px;
        ">Video will be playable after upload</div>
      </div>
    </div>
    ''';
  }
}
