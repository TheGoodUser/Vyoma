import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' show parse;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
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
        final String tagName = node.localName ?? '';
        String? src = node.attributes['src'];
        final String rawTag = node.outerHtml;

        // video with source
        if (tagName == 'video' && src == null) {
          final sourceElement = node.querySelector('source');
          if (sourceElement != null) {
            src = sourceElement.attributes['src'];
          }
        }

        // audio with source
        if (tagName == 'audio' && src == null) {
          final sourceElement = node.querySelector('source');
          if (sourceElement != null) {
            src = sourceElement.attributes['src'];
          }
        }

        if ((tagName == 'img' ||
                tagName == 'video' ||
                tagName == 'audio' ||
                tagName == 'iframe') &&
            src != null) {
          result.add({rawTag: src});
        } else {
          result.add({rawTag: null});
        }
      } else if (node.nodeType == dom.Node.TEXT_NODE) {
        final text = node.text?.trim() ?? '';
        if (text.isNotEmpty) {
          result.add({text: null});
        }
      }
    }
    return result;
  }

  /// Supabase Storage URLs
  static Future<String> _retrieveStorageUrl(
    String channelId,
    String articleId,
    String mediaPath,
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

    final file = File(mediaPath);
    if (!await file.exists()) {
      throw Exception("File doesn't exists: $mediaPath");
    }

    final mime = getMimeType(getFileExtension(mediaPath));
    await bucketObj.upload(
      path,
      file,
      fileOptions: FileOptions(upsert: true, contentType: mime),
    );

    // get public url
    return bucketObj.getPublicUrl(path);
  }

  /// [USE]: Upserts the thumbnail or cover image in storage
  /// It returns content in HTML format with updated network URLs.
  /// This function replaces the local media URLs with the public network URLs
  static Future<List<String>> getContentMedia({
    required String channelId,
    required String articleId,
    required String htmlContent,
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

        try {
          final networkUrl = await _retrieveStorageUrl(
            channelId,
            articleId,
            path,
            FileType.typeOf(tag),
          );
          return tag.replaceAll(path, networkUrl);
        } catch (e) {
          debugPrint("Error retrieving storage URL for $path: $e");
          return tag;
        }
      }).toList(),
    );
  }

  /// [USE]: update the thumbnail or cover image in storage.
  /// [RETURNS]: public url of the updated cover image.
  static Future<String> getCoverImageUrl({
    required String channelId,
    required String articleId,
    required String coverImagePath,
  }) async {
    final id = _currentUserId();
    if (id == null) return '';

    if (!isNetworkUrl(coverImagePath)) {
      final networkUrl = await _retrieveStorageUrl(
        channelId,
        articleId,
        coverImagePath,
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
