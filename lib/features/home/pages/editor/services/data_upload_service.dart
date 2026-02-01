import 'dart:io';

import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' show parse;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:vyoma/core/services/image_resizer.dart';
import 'package:vyoma/core/services/image_water_marker.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
import 'package:vyoma/core/services/video_water_marker.dart';
import 'package:vyoma/features/home/pages/editor/services/get_file_extension.dart';
import 'package:vyoma/features/home/pages/editor/services/get_mime_type.dart';

import '../../../../../core/constants/enums/file_type.dart';

class ArticleUploadService {
  ArticleUploadService._();

  static final _supabase = Supabase.instance.client;
  static final _articlesTable = "articles";
  static final _articlesBucket = "article_details";

  static String? _currentUserId() {
    final id = _supabase.auth.currentUser?.id;
    return id;
  }

  /// Step1: Split them distinctly
  /// Output Format:- element: null || src
  static List<Map<String, String?>> _parseHtmlToMapList(String htmlString) {
    List<Map<String, String?>> result = [];

    // Parse the raw HTML into a document structure
    final document = parse(htmlString);
    final body = document.body;
    if (body == null) return [];

    // Iterate through every top-level node (tags or plain text)
    for (var node in body.nodes) {
      if (node is dom.Element) {
        final String rawTag = node.outerHtml;

        // Check if the node itself is a media element or contains one
        dom.Element? mediaElement;
        const mediaTags = ['img', 'video', 'audio', 'iframe'];

        if (mediaTags.contains(node.localName)) {
          mediaElement = node;
        } else {
          // Look for nested media elements
          mediaElement = node.querySelector(mediaTags.join(', '));
        }

        if (mediaElement != null) {
          final String mediaTagName = mediaElement.localName ?? '';
          String? src = mediaElement.attributes['src'];

          // Handle video/audio with nested <source> tags
          if (src == null &&
              (mediaTagName == 'video' || mediaTagName == 'audio')) {
            src = mediaElement.querySelector('source')?.attributes['src'];
          }

          if (src != null) {
            result.add({rawTag: src});
            continue;
          }
        }

        // Default case: no media found or no src
        result.add({rawTag: null});
      } else if (node.nodeType == dom.Node.TEXT_NODE) {
        final text = node.text?.trim() ?? '';
        if (text.isNotEmpty) {
          result.add({text: null});
        }
      }
    }
    return result;
  }

  /// get Water marked image URLs
  static Future<String> _getWatermarkedFileUrl(
    String channelId,
    String articleId,
    String mediaPath,
    String channelName,
    FileType type, {
    String? fileName,
  }) async {
    final id = _currentUserId();
    if (id == null) return "";

    final ext = mediaPath.split('.').last;

    final fileNameWithExt = fileName ?? const Uuid().v4();

    /// channel_id > article_id > media_type > file_name.<extension>
    final path = "$channelId/$articleId/${type.name}/$fileNameWithExt.$ext";

    final bucketObj = _supabase.storage.from(_articlesBucket);

    final mime = getMimeType(getFileExtension(mediaPath));

    final file = File(mediaPath);
    if (!await file.exists()) {
      throw Exception("File doesn't exists: $mediaPath");
    }

    if (type == FileType.image) {
      final byteData = await file.readAsBytes();
      final originalBytes = byteData.buffer.asUint8List();

      /// RESIZE IMAGE (DIMENSION + SIZE)
      final processedBytes = await ImageConversion.start(
        originalBytes: originalBytes,
      );

      /// WATERMARKING IMAGES
      final byteArray = await ImageWaterMarker.start(
        originalImageBytes: processedBytes,
        watermarkText: channelName.toUpperCase(),
        opacity: 0.3,
        fontSize: 30,
        rotationDegrees: 30,
        repeat: true,
        repeatSpacing: 300,
      );

      if (byteArray != null) {
        await bucketObj.uploadBinary(
          path,
          byteArray,
          fileOptions: FileOptions(upsert: true, contentType: mime),
        );
      } else {
        throw Exception(
          "DATA_UPLOAD_SERVICE: IMG WM BYTEARRAY FOUND TO BE NULL",
        );
      }

      // get public url
      return bucketObj.getPublicUrl(path);
    } else if (type == FileType.video) {
      final newWmVideoFile = await VideoWaterMarker.start(
        inputVideoPath: mediaPath,
        watermarkText: channelName,
      );

      if (newWmVideoFile != null) {
        await bucketObj.upload(
          path,
          newWmVideoFile,
          fileOptions: FileOptions(upsert: true, contentType: mime),
        );
        // get public url
        return bucketObj.getPublicUrl(path);
      } else {
        throw Exception(
          "DATA_UPLOAD_SERVICE: VIDEO WM NEW_WM_VIDEO_FILE FOUND TO BE NULL",
        );
      }
    } else {
      await bucketObj.upload(
        path,
        file,
        fileOptions: FileOptions(upsert: true, contentType: mime),
      );
      // get public url
      return bucketObj.getPublicUrl(path);
    }
  }

  /// [USE]: Upserts the thumbnail or cover image in storage
  /// It returns content in HTML format with updated network URLs.
  /// This function replaces the local media URLs with the public network URLs
  static Future<List<String>> getContentMedia({
    required String channelId,
    required String articleId,
    required String htmlContent,
    required String channelName,
  }) async {
    if (htmlContent.isEmpty) return [];

    final List<Map<String, String?>> list = _parseHtmlToMapList(htmlContent);

    return await Future.wait(
      list.map((element) async {
        final String tag = element.keys.first;
        final String? path = element.values.first;

        // no src html tags
        if (path == null) return tag;

        // already a network url
        if (isNetworkUrl(path)) return tag;

        final networkUrl = await _getWatermarkedFileUrl(
          channelId,
          articleId,
          path,
          channelName,
          FileType.typeOf(tag),
        );
        return tag.replaceAll(path, networkUrl);
      }).toList(),
    );
  }

  /// [USE]: update the thumbnail or cover image in storage.
  /// [RETURNS]: public url of the updated cover image.
  static Future<String> getCoverImageUrl({
    required String channelId,
    required String articleId,
    required String coverImagePath,
    required String channelName,
  }) async {
    final id = _currentUserId();
    if (id == null) return '';

    if (!isNetworkUrl(coverImagePath)) {
      final networkUrl = await _getWatermarkedFileUrl(
        channelId,
        articleId,
        coverImagePath,
        channelName,
        FileType.image,
        fileName: 'thumbnail',
      );
      return networkUrl;
    } else {
      return coverImagePath;
    }
  }

  /// [USE] Upload article details to database table [_articlesTable]
  static Future<void> upsertToTable(
    Map<String, dynamic> object,
    String articleId,
  ) async {
    final id = _currentUserId();
    if (id == null) return;
    await _supabase.from(_articlesTable).upsert(object, onConflict: 'id');
  }
}
