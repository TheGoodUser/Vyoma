String hi2EngSlug(String sentence) {
  /// Mapping for consonants (default with 'a' sound)
  const Map<String, String> consonants = {
    'क': 'ka',
    'ख': 'kha',
    'ग': 'ga',
    'घ': 'gha',
    'ङ': 'nga',
    'च': 'cha',
    'छ': 'chha',
    'ज': 'ja',
    'झ': 'jha',
    'ञ': 'nya',
    'ट': 'ta',
    'ठ': 'tha',
    'ड': 'da',
    'ढ': 'dha',
    'ण': 'na',
    'त': 'ta',
    'थ': 'tha',
    'द': 'da',
    'ध': 'dha',
    'न': 'na',
    'प': 'pa',
    'फ': 'pha',
    'ब': 'ba',
    'भ': 'bha',
    'म': 'ma',
    'य': 'ya',
    'र': 'ra',
    'ल': 'la',
    'व': 'va',
    'श': 'sha',
    'ष': 'sha',
    'स': 'sa',
    'ह': 'ha',
    'ळ': 'la',
    'क्ष': 'ksha',
    'त्र': 'tra',
    'ज्ञ': 'gya',
  };

  /// Mapping for matras (vowel signs)
  const Map<String, String> matras = {
    'ा': 'a',
    'ि': 'i',
    'ी': 'ee',
    'ु': 'u',
    'ू': 'oo',
    'ृ': 'ri',
    'े': 'e',
    'ै': 'ai',
    'ो': 'o',
    'ौ': 'au',
    'ं': 'n',
    'ः': 'ah',
    '़': '',
    'ाँ': 'an',
  };

  /// Mapping for independent vowels
  const Map<String, String> vowels = {
    'अ': 'a',
    'आ': 'aa',
    'इ': 'i',
    'ई': 'ee',
    'उ': 'u',
    'ऊ': 'oo',
    'ऋ': 'ri',
    'ए': 'e',
    'ऐ': 'ai',
    'ओ': 'o',
    'औ': 'au',
  };

  /// Special characters
  /// // A "Cheat Sheet" of Dart Characters
  var specialCharacters = [
    '!',
    '@',
    '#',
    '\$',
    '%',
    '^',
    '&',
    '*',
    '(',
    ')',
    '-',
    '+',
    '=',
    '{',
    '}',
    '[',
    ']',
    '|',
    '\\',
    ':',
    ';',
    '"',
    '<',
    '>',
    ',',
    '.',
    '?',
    '/',
    '।',
  ];

  /// Halant/Virama
  const String virama = '्';

  List<String> words = sentence.split(' ');
  List<String> outputWords = [];

  for (String word in words) {
    String res = "";
    List<String> chars = word.split('');
    int n = chars.length;

    for (int i = 0; i < n; i++) {
      String char = chars[i];

      // 1. Handle Independent Vowels
      if (vowels.containsKey(char)) {
        res += vowels[char]!;
      } else if (specialCharacters.contains(char)) {
        res = res.replaceAll(char, '');
      }
      // 2. Handle Consonants
      else if (consonants.containsKey(char)) {
        String phonetic = consonants[char]!;

        // Lookahead logic
        String? nextChar = (i + 1 < n) ? chars[i + 1] : null;

        if (nextChar == virama) {
          // Remove the 'a' from 'ka' to make it 'k'
          res += phonetic.substring(0, phonetic.length - 1);
        } else if (matras.containsKey(nextChar)) {
          // Remove the 'a' because a matra will replace it
          res += phonetic.substring(0, phonetic.length - 1);
        } else if (nextChar == null) {
          // Word-end Schwa Deletion
          res += phonetic.substring(0, phonetic.length - 1);
        } else {
          // Standard consonant followed by another consonant
          res += phonetic;
        }
      }
      // 3. Handle Matras
      else if (matras.containsKey(char)) {
        res += matras[char]!;
      }
      // 4. Handle Virama (Skip it as it's handled in consonant logic)
      else if (char == virama) {
        continue;
      }
      // 5. Handle everything else
      else {
        res += char;
      }
    }
    outputWords.add(res);
  }

  final slug = outputWords.join('-');

  return (slug.isNotEmpty ? slug : sentence).trim();
}
