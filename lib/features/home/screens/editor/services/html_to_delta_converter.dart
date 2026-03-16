import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;

List<Map<String, dynamic>> convertHtmlToDelta(List<String> htmlList) {
  final operations = <Map<String, dynamic>>[];

  void addOperation(String text, [Map<String, dynamic>? attributes]) {
    if (text.isEmpty) return;

    if (attributes != null && attributes.isNotEmpty) {
      operations.add({
        'insert': text,
        'attributes': {...attributes},
      });
    } else {
      operations.add({'insert': text});
    }
  }

  void ensureNewLine([Map<String, dynamic>? blockAttrs]) {
    if (operations.isEmpty) {
      addOperation('\n', blockAttrs);
      return;
    }

    final lastOp = operations.last;
    final lastInsert = lastOp['insert'];

    if (lastInsert is String && lastInsert.endsWith('\n')) {
      if (blockAttrs != null) {
        final currentAttrs =
            (lastOp['attributes'] as Map<String, dynamic>?) ?? {};
        lastOp['attributes'] = {...currentAttrs, ...blockAttrs};
      }
    } else {
      addOperation('\n', blockAttrs);
    }
  }

  for (final htmlString in htmlList) {
    if (htmlString.trim().isEmpty) continue;

    final document = html_parser.parseFragment(htmlString);

    void processNode(
      dom.Node node,
      Map<String, dynamic> inheritedAttrs, {
      bool inBlockquote = false,
      String? listType,
      int? headerLevel,
      String? align,
    }) {
      if (node is dom.Text) {
        String text = node.text.replaceAll(RegExp(r'\s+'), ' ');

        if (operations.isNotEmpty &&
            operations.last['insert'] == '\n' &&
            text.startsWith(' ')) {
          text = text.replaceFirst(' ', '');
        }

        if (text.isNotEmpty && text != ' ') {
          addOperation(text, inheritedAttrs);
        } else if (text == ' ' &&
            operations.isNotEmpty &&
            operations.last['insert'] is String &&
            !operations.last['insert'].endsWith('\n')) {
          addOperation(text, inheritedAttrs);
        }
      } else if (node is dom.Element) {
        final attrs = <String, dynamic>{...inheritedAttrs};
        final tagName = node.localName ?? '';

        if (tagName == 'strong' || tagName == 'b') attrs['bold'] = true;
        if (tagName == 'em' || tagName == 'i') attrs['italic'] = true;
        if (tagName == 'u') attrs['underline'] = true;
        if (tagName == 's' || tagName == 'strike' || tagName == 'del') {
          attrs['strike'] = true;
        }

        final style = node.attributes['style'] ?? '';
        String? currentAlign = align;
        if (style.isNotEmpty) {
          final colorMatch = RegExp(r'color:\s*([^;]+)').firstMatch(style);
          if (colorMatch != null) {
            attrs['color'] = colorMatch.group(1)!.trim().replaceAll(';', '');
          }

          final alignMatch = RegExp(r'text-align:\s*([^;]+)').firstMatch(style);
          if (alignMatch != null) {
            final alignValue = alignMatch.group(1)!.trim().replaceAll(';', '');
            if (['left', 'center', 'right', 'justify'].contains(alignValue)) {
              currentAlign = alignValue;
            }
          }

          final sizeMatch = RegExp(r'font-size:\s*([^;]+)').firstMatch(style);
          if (sizeMatch != null) {
            final sizeStr = sizeMatch.group(1)!.trim().replaceAll(';', '');
            if (sizeStr.contains('em')) {
              final value = double.tryParse(sizeStr.replaceAll('em', ''));
              if (value != null) {
                if (value >= 2.5) {
                  attrs['size'] = 'huge';
                } else if (value >= 1.5) {
                  attrs['size'] = 'large';
                } else if (value <= 0.75) {
                  attrs['size'] = 'small';
                }
              }
            }
          }
        }

        if (tagName == 'br') {
          // If a <br> is at the very start of a fragment or follows another newline,
          // and it's being added by your delta_to_html afterRender, it might be redundant.
          // However, to keep your "2 br = 1 line gap" logic, we only skip if it's the very first op.
          if (operations.isEmpty) return;

          final lineAttrs = <String, dynamic>{};
          if (inBlockquote) lineAttrs['blockquote'] = true;
          if (listType != null) lineAttrs['list'] = listType;
          if (headerLevel != null) lineAttrs['header'] = headerLevel;
          if (currentAlign != null) lineAttrs['align'] = currentAlign;
          addOperation('\n', lineAttrs.isNotEmpty ? lineAttrs : null);
          return;
        }

        if (tagName == 'a') {
          final href = node.attributes['href'] ?? '';
          if (href.isNotEmpty) attrs['link'] = href;
        }

        if (tagName == 'img') {
          operations.add({
            'insert': {'image': node.attributes['src'] ?? ''},
          });
          return;
        }

        if (tagName == 'video' || tagName == 'audio') {
          final src =
              node.attributes['src'] ??
              node.querySelector('source')?.attributes['src'] ??
              '';
          if (src.isNotEmpty) {
            operations.add({
              'insert': {tagName: src},
            });
          }
          return;
        }

        if (tagName == 'blockquote' || tagName == 'quotes') {
          ensureNewLine();
          for (final child in node.nodes) {
            processNode(child, attrs, inBlockquote: true, align: currentAlign);
          }
          ensureNewLine({
            'blockquote': true,
            if (currentAlign != null) 'align': currentAlign,
          });
          return;
        }

        if (tagName.startsWith('h') && tagName.length == 2) {
          final level = int.tryParse(tagName.substring(1));
          if (level != null && level >= 1 && level <= 6) {
            ensureNewLine();
            for (final child in node.nodes) {
              processNode(
                child,
                attrs,
                inBlockquote: inBlockquote,
                align: currentAlign,
              );
            }
            ensureNewLine({
              'header': level,
              if (inBlockquote) 'blockquote': true,
              if (currentAlign != null) 'align': currentAlign,
            });
            return;
          }
        }

        if (tagName == 'ul' || tagName == 'ol') {
          ensureNewLine();
          final type = tagName == 'ol' ? 'ordered' : 'bullet';
          for (final child in node.children) {
            if (child.localName == 'li') {
              for (final liChild in child.nodes) {
                processNode(
                  liChild,
                  attrs,
                  inBlockquote: inBlockquote,
                  align: currentAlign,
                );
              }
              ensureNewLine({
                'list': type,
                if (inBlockquote) 'blockquote': true,
                if (currentAlign != null) 'align': currentAlign,
              });
            }
          }
          return;
        }

        if (tagName == 'pre' || tagName == 'code') {
          ensureNewLine();
          addOperation(node.text);
          ensureNewLine({
            'code-block': true,
            if (currentAlign != null) 'align': currentAlign,
          });
          return;
        }

        if (['p', 'div'].contains(tagName)) {
          // If the paragraph is the first thing in the list, we don't need a leading newline.
          // Otherwise, ensure we are on a new line.
          if (operations.isNotEmpty &&
              operations.last['insert'] is String &&
              !operations.last['insert'].endsWith('\n')) {
            ensureNewLine();
          }

          for (final child in node.nodes) {
            processNode(
              child,
              attrs,
              inBlockquote: inBlockquote,
              align: currentAlign,
            );
          }

          final lineAttrs = <String, dynamic>{};
          if (inBlockquote) lineAttrs['blockquote'] = true;
          if (currentAlign != null) lineAttrs['align'] = currentAlign;
          ensureNewLine(lineAttrs.isNotEmpty ? lineAttrs : null);
          return;
        }

        for (final child in node.nodes) {
          processNode(
            child,
            attrs,
            inBlockquote: inBlockquote,
            align: currentAlign,
          );
        }
      }
    }

    for (final node in document.nodes) {
      processNode(node, {});
    }
  }

  ensureNewLine();

  return operations;
}
