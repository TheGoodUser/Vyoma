import 'dart:developer';

import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/services/network_url_validator.dart';

Future<String> convertDeltaToHtml(
  List<Map<String, dynamic>> deltaContent,
) async {
  QuillDeltaToHtmlConverter converter = QuillDeltaToHtmlConverter(
    deltaContent,
    _converterOptions,
  );

  converter.beforeRender = (GroupType groupType, TDataGroup data) {
    if (groupType == GroupType.block && data is BlockGroup) {
      final op = data.op;
      // We only want to intercept blockquotes if they don't have special alignment
      // or other attributes that the default renderer handles better.
      if (op.attributes.align != null) {
        return null; // Let default renderer handle aligned blocks
      } else if (op.attributes['blockquote'] == true) {
        // CUSTOM FORMATTED QUOTES
        String value = data.ops.first.insert.value.toString();
        if (isNetworkUrl(value)) {
          String newValue = '<img src=$value  alt="Image"/>';
          return AppStrings.quotesHtmlCode(newValue);
        }
        return AppStrings.quotesHtmlCode(value);
      }
    }

    // inline groups (images + texts)
    if (groupType == GroupType.inlineGroup && data is InlineGroup) {
      for (var op in data.ops) {
        final dataMap = op.insert;
        final value = dataMap.value.toString().trim();

        if (dataMap.type == DataType.image && value.isNotEmpty) {
          // Image
          String imgSrc = dataMap.value;
          return '<img src=$imgSrc alt="Article Image" style="width:100%; border-radius: 8px;" />';
        }
        return null;
      }
    }

    // videos
    if (groupType == GroupType.video && data is VideoItem) {
      String videoSrc = data.op.insert.value;
      return AppStrings.videoUploadedPlayableMessage(videoSrc: videoSrc);
    }
    return null;
  };

  // Removed afterRender logic that was prepending <br> tags to aligned blocks.
  // This prevents extra newlines from accumulating during round-trip conversions.
  converter.afterRender = (GroupType groupType, String html) {
    return html;
  };

  final html = converter.convert();
  return html;
}

final _converterOptions = ConverterOptions(
  sanitizerOptions: OpAttributeSanitizerOptions(allow8DigitHexColors: true),
  multiLineBlockquote: true,
  converterOptions: OpConverterOptions(
    paragraphTag: 'p',
    inlineStyles: InlineStyles({
      'align': InlineStyleType(
        fn: (value, op) {
          return 'text-align: ${value.toLowerCase()};';
        },
      ),
      'color': InlineStyleType(
        fn: (value, op) {
          final colorWithoutAlpha = value.length == 9
              ? value.substring(0, 7)
              : value;
          return 'color: $colorWithoutAlpha;';
        },
      ),
      'background': InlineStyleType(
        fn: (value, op) {
          final colorWithoutAlpha = value.length == 9
              ? value.substring(0, 7)
              : value;
          return 'background-color: $colorWithoutAlpha;';
        },
      ),
    }),
    encodeHtml: true,
    inlineStylesFlag: true,
    allowBackgroundClasses: true,
  ),
);
