enum SocialsListEnum {
  facebook,
  instagram,
  x, // Formerly Twitter
  linkedin,
  tiktok,
  snapchat,
  whatsapp,
  telegram,
  youtube,
  reddit,
  pinterest,
  threads,
  discord;

  static SocialsListEnum? fromUrl(String url) {
    // 1. Clean and parse the URL
    final uri = Uri.tryParse(url.trim());
    if (uri == null || !uri.hasAuthority) return null;

    final host = uri.host.toLowerCase();

    final Map<SocialsListEnum, List<String>> patterns = {
      SocialsListEnum.x: ['x.com', 'twitter.com', 't.co'],
      SocialsListEnum.facebook: ['facebook.com', 'fb.com', 'fb.me'],
      SocialsListEnum.instagram: ['instagram.com', 'instagr.am', 'ig.me'],
      SocialsListEnum.youtube: ['youtube.com', 'youtu.be'],
      SocialsListEnum.linkedin: ['linkedin.com', 'lnkd.in'],
      SocialsListEnum.tiktok: ['tiktok.com', 'vm.tiktok.com'],
      SocialsListEnum.whatsapp: ['whatsapp.com', 'wa.me'],
      SocialsListEnum.telegram: ['telegram.org', 't.me'],
      SocialsListEnum.reddit: ['reddit.com', 'redd.it'],
      SocialsListEnum.discord: ['discord.com', 'discord.gg'],
      SocialsListEnum.threads: ['threads.net'],
      SocialsListEnum.pinterest: ['pinterest.com', 'pin.it'],
    };

    for (var entry in patterns.entries) {
      // Check if the host IS exactly the domain or ENDS with .domain (to catch subdomains like www.)
      if (entry.value.any(
        (domain) => host == domain || host.endsWith('.$domain'),
      )) {
        return entry.key;
      }
    }
    return null;
  }

  // Returns a formatted name for UI display
  String get displayName {
    switch (this) {
      case SocialsListEnum.facebook:
        return "Facebook";
      case SocialsListEnum.instagram:
        return "Instagram";
      case SocialsListEnum.x:
        return "X (Twitter)";
      case SocialsListEnum.linkedin:
        return "LinkedIn";
      case SocialsListEnum.tiktok:
        return "TikTok";
      case SocialsListEnum.snapchat:
        return "Snapchat";
      case SocialsListEnum.whatsapp:
        return "WhatsApp";
      case SocialsListEnum.telegram:
        return "Telegram";
      case SocialsListEnum.youtube:
        return "YouTube";
      case SocialsListEnum.reddit:
        return "Reddit";
      case SocialsListEnum.pinterest:
        return "Pinterest";
      case SocialsListEnum.threads:
        return "Threads";
      case SocialsListEnum.discord:
        return "Discord";
    }
  }

  // Example of how to associate brand colors
  int get brandColor {
    switch (this) {
      case SocialsListEnum.facebook:
        return 0xFF1877F2;
      case SocialsListEnum.instagram:
        return 0xFFE4405F;
      case SocialsListEnum.x:
        return 0xFF000000;
      case SocialsListEnum.linkedin:
        return 0xFF0A66C2;
      case SocialsListEnum.tiktok:
        return 0xFF000000;
      case SocialsListEnum.snapchat:
        return 0xFFFFFC00;
      case SocialsListEnum.whatsapp:
        return 0xFF25D366;
      case SocialsListEnum.telegram:
        return 0xFF0088CC;
      case SocialsListEnum.youtube:
        return 0xFFFF0000;
      case SocialsListEnum.reddit:
        return 0xFFFF4500;
      case SocialsListEnum.pinterest:
        return 0xFFE60023;
      case SocialsListEnum.threads:
        return 0xFF000000;
      case SocialsListEnum.discord:
        return 0xFF5865F2;
      // Default Grey
    }
  }
}
