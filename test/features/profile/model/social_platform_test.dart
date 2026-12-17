import 'package:flutter_test/flutter_test.dart';
import 'package:resonate/features/profile/model/social_platform.dart';

void main() {
  group('SocialLinks.normalize', () {
    test('adds https when no scheme is given', () {
      expect(
        SocialLinks.normalize(' twitter.com/me '),
        'https://twitter.com/me',
      );
    });

    test('keeps an existing scheme', () {
      expect(SocialLinks.normalize('http://example.com'), 'http://example.com');
    });

    test('returns empty for blank input', () {
      expect(SocialLinks.normalize('   '), '');
    });
  });

  group('SocialLinks.isValid', () {
    test('accepts normal links', () {
      expect(SocialLinks.isValid('twitter.com/user'), isTrue);
      expect(SocialLinks.isValid('https://www.instagram.com/u'), isTrue);
      expect(SocialLinks.isValid('linkedin.com/in/someone'), isTrue);
    });

    test('rejects bad input', () {
      expect(SocialLinks.isValid(''), isFalse);
      expect(SocialLinks.isValid('hello'), isFalse);
      expect(SocialLinks.isValid('https://example.'), isFalse);
      expect(SocialLinks.isValid('a.b'), isFalse);
      expect(SocialLinks.isValid('https://exa mple.com'), isFalse);
    });

    test('rejects non-http schemes', () {
      expect(SocialLinks.isValid('javascript:alert(1)'), isFalse);
      expect(SocialLinks.isValid('ftp://example.com'), isFalse);
      expect(SocialLinks.isValid('https://localhost'), isFalse);
    });

    test('rejects links longer than the column size', () {
      final long = 'https://example.com/${'a' * SocialLinks.maxLength}';
      expect(SocialLinks.isValid(long), isFalse);
    });
  });

  group('SocialLinks.detectPlatform', () {
    test('detects before the TLD is typed', () {
      expect(SocialLinks.detectPlatform('www.twitter'), SocialPlatform.x);
      expect(SocialLinks.detectPlatform('x.'), SocialPlatform.x);
      expect(SocialLinks.detectPlatform('instagram'), SocialPlatform.instagram);
    });

    test('does not guess on a lone x', () {
      expect(SocialLinks.detectPlatform('x'), isNull);
      expect(SocialLinks.detectPlatform('xyz.com'), isNull);
    });

    test('detects full links and common variants', () {
      expect(
        SocialLinks.detectPlatform('https://www.instagram.com/foo'),
        SocialPlatform.instagram,
      );
      expect(
        SocialLinks.detectPlatform('linkedin.com/in/a'),
        SocialPlatform.linkedin,
      );
      expect(
        SocialLinks.detectPlatform('m.facebook.com'),
        SocialPlatform.facebook,
      );
      expect(
        SocialLinks.detectPlatform('youtu.be/abc'),
        SocialPlatform.youtube,
      );
      expect(
        SocialLinks.detectPlatform('github.com/me'),
        SocialPlatform.github,
      );
    });

    test('returns null for unknown or spoofed hosts', () {
      expect(SocialLinks.detectPlatform('example.com'), isNull);
      expect(
        SocialLinks.detectPlatform('https://twitter.com@evil.com'),
        isNull,
      );
      expect(SocialLinks.detectPlatform(''), isNull);
    });
  });
  group('SocialLinks.dedupKey', () {
    test('ignores scheme and host casing', () {
      expect(
        SocialLinks.dedupKey('HTTPS://Example.COM/profile'),
        SocialLinks.dedupKey('https://example.com/profile'),
      );
    });

    test('keeps path and query casing', () {
      expect(
        SocialLinks.dedupKey('https://example.com/Profile'),
        isNot(SocialLinks.dedupKey('https://example.com/profile')),
      );
      expect(
        SocialLinks.dedupKey('https://example.com/p?id=A'),
        isNot(SocialLinks.dedupKey('https://example.com/p?id=a')),
      );
    });
  });
}
