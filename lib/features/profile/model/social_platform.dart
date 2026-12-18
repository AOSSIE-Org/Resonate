/// Social platforms Resonate can recognise from a profile link.
enum SocialPlatform {
  x('X'),
  instagram('Instagram'),
  linkedin('LinkedIn'),
  github('GitHub'),
  youtube('YouTube'),
  facebook('Facebook');

  const SocialPlatform(this.label);

  final String label;
}

/// Pure helpers for normalising, validating and recognising social links.
abstract final class SocialLinks {
  static const int maxLinks = 7;

  /// Matches the column size of `socialLinks` in the Appwrite schema.
  static const int maxLength = 512;

  static final RegExp _scheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.\-]*://');

  static const Map<String, SocialPlatform> _domains = {
    'twitter': SocialPlatform.x,
    'x': SocialPlatform.x,
    'instagram': SocialPlatform.instagram,
    'linkedin': SocialPlatform.linkedin,
    'lnkd': SocialPlatform.linkedin,
    'github': SocialPlatform.github,
    'youtube': SocialPlatform.youtube,
    'youtu': SocialPlatform.youtube,
    'facebook': SocialPlatform.facebook,
  };

  /// Trims the input and adds `https://` when no scheme was typed.
  static String normalize(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return '';
    return _scheme.hasMatch(trimmed) ? trimmed : 'https://$trimmed';
  }

  /// Key used to spot duplicate links. Scheme and host are case-insensitive,
  /// but paths and queries are not (example.com/Profile and
  /// example.com/profile can be different pages), so only the first two are
  /// lowercased.
  static String dedupKey(String link) {
    final uri = Uri.tryParse(link);
    if (uri == null || uri.host.isEmpty) return link;
    final userInfo = uri.userInfo.isEmpty ? '' : '${uri.userInfo}@';
    final port = uri.hasPort ? ':${uri.port}' : '';
    final query = uri.hasQuery ? '?${uri.query}' : '';
    final fragment = uri.hasFragment ? '#${uri.fragment}' : '';
    return '${uri.scheme.toLowerCase()}://$userInfo${uri.host.toLowerCase()}'
        '$port${uri.path}$query$fragment';
  }

  /// Whether [input] is a usable http(s) link.
  static bool isValid(String input) {
    final value = input.trim();
    if (value.isEmpty || RegExp(r'\s').hasMatch(value)) return false;

    final normalized = normalize(value);
    if (normalized.length > maxLength) return false;

    final uri = Uri.tryParse(normalized);
    if (uri == null) return false;
    if (uri.scheme != 'http' && uri.scheme != 'https') return false;

    final labels = uri.host.split('.');
    return labels.length >= 2 &&
        labels.every((label) => label.isNotEmpty) &&
        labels.last.length >= 2;
  }

  /// Recognises the platform while the user is still typing, so the label can
  /// change as soon as the domain name is complete, before `.com` is typed.
  static SocialPlatform? detectPlatform(String input) {
    var host = input.trim().toLowerCase();
    host = host.replaceFirst(_scheme, '');
    host = host.split(RegExp(r'[/?#]')).first;
    host = host.split('@').last;
    host = host.split(':').first;
    if (host.startsWith('www.')) host = host.substring(4);

    final hasDot = host.contains('.');
    final labels = host.split('.').where((label) => label.isNotEmpty).toList();
    if (labels.isEmpty) return null;

    final domain = labels.length >= 2
        ? labels[labels.length - 2]
        : labels.first;

    // A lone "x" is too ambiguous while typing (xyz.com); wait for the dot.
    if (domain == 'x' && !hasDot) return null;
    return _domains[domain];
  }
}
