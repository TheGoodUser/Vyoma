bool isNetworkUrl(String url) {
  // 1. Trim and check for emptiness
  final cleanUrl = url.trim();
  if (cleanUrl.isEmpty) return false;

  try {
    final uri = Uri.parse(cleanUrl);

    // 2. Check if the scheme is explicitly 'http' or 'https'
    // This distinguishes it from 'file://', 'data:', 'blob:', or 'assets/'
    if (uri.scheme == 'http' || uri.scheme == 'https') {

      // 3. Ensure it has a host (e.g., 'google.com' or an IP)
      // A valid network URL must have an authority/host
      return uri.hasAuthority && uri.host.isNotEmpty;
    }

    return false;
  } catch (e) {
    // If Uri.parse fails, it's definitely not a valid network URL
    return false;
  }
}