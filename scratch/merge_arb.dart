import 'dart:convert';
import 'dart:io';

String toCamelCase(String text) {
  // Remove special characters that are not letters or numbers
  text = text.replaceAll(RegExp(r'[^a-zA-Z0-9_\s]'), '');
  text = text.replaceAll('_', ' ');
  List<String> words = text.split(' ').where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return '';
  String result = words[0].toLowerCase();
  for (int i = 1; i < words.length; i++) {
    result += words[i].substring(0, 1).toUpperCase() + words[i].substring(1).toLowerCase();
  }
  return result;
}

void main() async {
  final jsonFile = File('lib/l10n/patient_ar.json');
  if (!jsonFile.existsSync()) {
    print('JSON file not found');
    return;
  }
  final Map<String, dynamic> jsonMap = json.decode(jsonFile.readAsStringSync());

  final enArbFile = File('lib/l10n/app_en.arb');
  final arArbFile = File('lib/l10n/app_ar.arb');

  Map<String, dynamic> enArb = {};
  Map<String, dynamic> arArb = {};

  if (enArbFile.existsSync()) enArb = json.decode(enArbFile.readAsStringSync());
  if (arArbFile.existsSync()) arArb = json.decode(arArbFile.readAsStringSync());

  for (var entry in jsonMap.entries) {
    String originalKey = entry.key;
    String arValue = entry.value.toString();

    // The English value is usually just the original key capitalized correctly, or something similar.
    // Let's create an English value from the key by replacing underscores with spaces and capitalizing.
    // E.g., "my_profile" -> "My Profile"
    String enValue = originalKey.replaceAll('_', ' ').replaceAllMapped(RegExp(r'\b\w'), (match) => match.group(0)!.toUpperCase());
    
    // Exception for already formatted strings
    if (originalKey == 'english_(us)') {
      enValue = 'English (US)';
    } else if (originalKey == 'العربية') {
      enValue = 'Arabic';
    }

    String camelKey = toCamelCase(originalKey);
    // Add prefix to avoid collision if needed, but simple camelCase should be fine
    
    if (camelKey.isEmpty || num.tryParse(camelKey[0]) != null) {
       // if it starts with a number, add prefix
       camelKey = 'txt' + camelKey;
    }

    if (!enArb.containsKey(camelKey)) {
      enArb[camelKey] = enValue;
      arArb[camelKey] = arValue;
    }
  }

  // Write back formatted
  enArbFile.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(enArb));
  arArbFile.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(arArb));

  print('Merged ${jsonMap.length} entries successfully!');
}
