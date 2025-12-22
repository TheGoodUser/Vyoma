import 'dart:convert';
import 'dart:io';
import 'package:pretty_json/pretty_json.dart';

import 'package:flutter/cupertino.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/features/home/editor/services/get_mime_type.dart';

Future<String> convertDeltaToHtml(
  List<Map<String, dynamic>> deltaContent,
) async {
  debugPrint('HTML CONTENT  ${prettyJson(deltaContent)}');
  List<Map<String, dynamic>> processedDelta = [];
  for (Map<String, dynamic> op in deltaContent) {
    Map<String, dynamic> processedOp = op;
    // IMAGES
    if (op['insert'] is Map && (op['insert'] as Map).containsKey('image')) {
      String imgSrc = (op['insert'] as Map)['image'];
      if (imgSrc.isNotEmpty &&
          (imgSrc.startsWith('/data/user/') ||
              imgSrc.startsWith('/storage/') ||
              !imgSrc.startsWith('http') && !imgSrc.startsWith('data:'))) {
        final file = File(imgSrc);
        if (await file.exists()) {
          try {
            final bytes = await file.readAsBytes();
            final base64Str = base64Encode(bytes);
            final extension = imgSrc.toLowerCase().split('.').last;
            final mimeType = getMimeType(extension);
            final dataUri = 'data:$mimeType;base64,$base64Str';
            processedOp['insert']['image'] = dataUri;
          } catch (e) {
            processedOp['insert'] = {'text': '[Video unavailable]'};
          }
        } else {
          processedOp['insert'] = {'text': '[Video unavailable]'};
        }
      }
    }

    // VIDEO
    // AUDIO
    processedDelta.add(processedOp);
  }

  QuillDeltaToHtmlConverter converter = QuillDeltaToHtmlConverter(
    processedDelta,
    _converterOptions,
  );

  converter.beforeRender = (GroupType groupType, TDataGroup data) {
    if (groupType == GroupType.block && data is BlockGroup) {
      // CUSTOM FORMATTED QUOTES
      String value = data.ops.first.insert.value.toString();
      if (value.contains("http") || value.contains("supabase")) {
        String newValue = '<img src=$value  alt="Image"/>';
        return AppStrings.quotesHtmlCode(newValue);
      }
      return AppStrings.quotesHtmlCode(value);
    }
    if (groupType == GroupType.video && data is VideoItem) {
      String videoSrc = data.op.insert.value;
      if (!videoSrc.startsWith('http')) {
        final String fileName = videoSrc.split('/').last;
        return AppStrings.videoUploadedPlayableMessage(videoSrc: fileName);
      }
    }

    // if (groupType == GroupType.audio) {
    //   return '<p>HELLO WORLD THIS IS AN AUDIO</p>';
    // }
    return null;
  };

  final html = converter.convert();
  return html;
}

final _converterOptions = ConverterOptions(
  sanitizerOptions: OpAttributeSanitizerOptions(allow8DigitHexColors: true),
  multiLineBlockquote: false,
  converterOptions: OpConverterOptions(
    inlineStyles: InlineStyles({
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
