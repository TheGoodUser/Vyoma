/// Helper for MIME type (expand as needed)
/// For images and videos
///  Default for JPG/JPEG
String getMimeType(String ext) {
  if(ext.contains('.')) {
    ext = ext.substring(1);
  }

  return switch (ext) {
    // Images
    'jpg' || 'jpeg' => 'image/jpeg',
    'png' => 'image/png',
    'gif' => 'image/gif',
    'webp' => 'image/webp',
    // Videos
    'flv' => 'video/x-flv',
    'mp4' => 'video/mp4',
    'm3u8' => 'application/x-mpegURL',
    'ts' => 'video/MP2T',
    '3gp' => 'video/3gpp',
    'mov' => 'video/quicktime',
    'avi' => 'video/x-msvideo',
    'wmv' => 'video/x-ms-wmv',
    // 'webm' => 'video/webm',
    'mkv' => 'video/x-matroska',
    'ogv' => 'video/ogg',
    // Audio
    'mp3' => 'audio/mpeg',
    'wav' => 'audio/wav',
    'ogg' => 'audio/ogg',
    'aac' => 'audio/aac',
    'flac' => 'audio/flac',
    'm4a' => 'audio/mp4',
    'wma' => 'audio/x-ms-wma',
    'opus' => 'audio/opus',
    'webm' => 'audio/webm', // Note: webm can be both audio and video
    'oga' => 'audio/ogg',
    'mid' || 'midi' => 'audio/midi',

    _ => 'image/jpeg', // Default for JPG/JPEG
  };
}
