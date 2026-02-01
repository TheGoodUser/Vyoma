import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:vyoma/core/widgets/audio_player.dart';

class AudioEmbed extends Embeddable {
  const AudioEmbed(String src) : super('audio', src);
  static const String key = 'audio';
}

class AudioEmbedBuilder extends EmbedBuilder {
  const AudioEmbedBuilder();

  @override
  String get key => AudioEmbed.key;

  @override
  bool get expanded => true; // Block-level embed

  @override
  String toPlainText(Embed node) => '[Audio]';

  @override
  Widget build(BuildContext context, EmbedContext embedContext) {
    final audioSrc = embedContext.node.value.data;
    final isReadOnly = embedContext.readOnly;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.audiotrack,
                size: 20,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  audioSrc.split('/').last,
                  style: embedContext.textStyle.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          if (!isReadOnly) ...[
            const SizedBox(height: 4),
            // AudioPlayerWidget(src: audioSrc),
          ] else
            const Text(
              'Audio player (read-only mode)',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
        ],
      ),
    );
  }
}
