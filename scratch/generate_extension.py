import json

with open('lib/l10n/app_en.arb', 'r', encoding='utf-8') as f:
    en_arb = json.load(f)

keys = [k for k in en_arb.keys() if not k.startswith('@')]

dart_code = """import 'package:flutter/material.dart';
import 'package:tabtaba/l10n/app_localizations.dart';

extension AppLocalizationsExt on AppLocalizations {
  String translate(String key) {
    final normalized = key.toLowerCase().replaceAll(' ', '').replaceAll('_', '').replaceAll('!', '').replaceAll('?', '').replaceAll('.', '').replaceAll(',', '').replaceAll('\\n', '').replaceAll('\\r', '').replaceAll("'", "");
    switch (normalized) {
"""

for k in keys:
    val = en_arb[k]
    # Remove single quotes and newlines for the 'normalized' string we match against
    normalized_val = val.lower().replace(' ', '').replace('_', '').replace('(', '').replace(')', '').replace('&', '').replace('?', '').replace('!', '').replace('.', '').replace(',', '').replace('\n', '').replace('\r', '').replace("'", "")
    
    dart_code += f"      case '{normalized_val}': return {k};\n"
    
    normalized_key = k.lower()
    if normalized_val != normalized_key:
        dart_code += f"      case '{normalized_key}': return {k};\n"

dart_code += """      default: return key;
    }
  }
}
"""

with open('lib/core/widgets/app_localizations_ext.dart', 'w', encoding='utf-8') as f:
    f.write(dart_code)

print("Extension generated!")
