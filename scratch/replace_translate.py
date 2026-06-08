import os
import re

def to_camel_case(text):
    text = re.sub(r'[^a-zA-Z0-9_\s]', '', text)
    text = text.replace('_', ' ')
    words = [w for w in text.split(' ') if w]
    if not words:
        return ''
    result = words[0].lower()
    for word in words[1:]:
        result += word[0].upper() + word[1:].lower()
    if result and result[0].isdigit():
        result = 'txt' + result
    return result

# We need to process lib/ directory
lib_dir = 'lib'

# Regex to match .translate('Some String') or .translate("Some String")
pattern = re.compile(r'\.translate\(([\'"])(.*?)\1\)')

# Find all dart files
dart_files = []
for root, _, files in os.walk(lib_dir):
    for file in files:
        if file.endswith('.dart'):
            dart_files.append(os.path.join(root, file))

modified_count = 0

for file_path in dart_files:
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()

    if '.translate' in content:
        # Check if AppLocalizations is imported
        needs_import = False
        def replace_match(match):
            global needs_import
            needs_import = True
            quote = match.group(1)
            original_string = match.group(2)
            camel_key = to_camel_case(original_string)
            if camel_key == 'englishus':
                camel_key = 'englishUs'
            elif camel_key == 'privacysecurity':
                camel_key = 'privacySecurity'
            elif camel_key == 'creditdebitcard':
                camel_key = 'creditDebitCard'
            return f"AppLocalizations.of(context)!.{camel_key}"

        # In some files they use `settings.translate` or `_settingsService.translate`
        # We replace `_settingsService.translate('...')` -> `AppLocalizations.of(context)!....`
        # wait, the regex above only matches `.translate('...')`
        # So `settings.translate('...')` becomes `settingsAppLocalizations.of(context)!....` which is wrong.
        # We need to match `[a-zA-Z0-9_]+\.translate\(`
        
        # New pattern:
        full_pattern = re.compile(r'[a-zA-Z0-9_]+\.translate\(([\'"])(.*?)\1\)')
        
        def replace_full_match(match):
            global needs_import
            needs_import = True
            quote = match.group(1)
            original_string = match.group(2)
            camel_key = to_camel_case(original_string)
            # Handle special cases matching the dart script
            if camel_key == 'englishus': camel_key = 'englishUs'
            if camel_key == 'creditdebitcard': camel_key = 'creditDebitCard'
            return f"AppLocalizations.of(context)!.{camel_key}"
            
        new_content, count = full_pattern.subn(replace_full_match, content)
        
        if count > 0:
            if 'import \'package:tabtaba/l10n/app_localizations.dart\';' not in new_content:
                # Add import at the top
                # find first import
                import_match = re.search(r'^import .*?;', new_content, re.MULTILINE)
                if import_match:
                    new_content = new_content[:import_match.end()] + "\nimport 'package:tabtaba/l10n/app_localizations.dart';" + new_content[import_match.end():]
                else:
                    new_content = "import 'package:tabtaba/l10n/app_localizations.dart';\n" + new_content

            with open(file_path, 'w', encoding='utf-8') as f:
                f.write(new_content)
            modified_count += 1
            print(f"Modified {file_path}")

print(f"Modified {modified_count} files.")
