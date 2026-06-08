import os
import re

lib_dir = 'lib'

dart_files = []
for root, _, files in os.walk(lib_dir):
    for file in files:
        if file.endswith('.dart'):
            dart_files.append(os.path.join(root, file))

modified_count = 0

for file_path in dart_files:
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()

    new_content = content
    
    # replace _settingsService.translate(
    new_content = re.sub(r'([_a-zA-Z0-9]+)\.translate\(', r'AppLocalizations.of(context)!.translate(', new_content)
    
    if new_content != content:
        # Need to add import for the extension
        if 'package:tabtaba/core/widgets/app_localizations_ext.dart' not in new_content:
            import_match = re.search(r'^import .*?;', new_content, re.MULTILINE)
            if import_match:
                new_content = new_content[:import_match.end()] + "\nimport 'package:tabtaba/l10n/app_localizations.dart';\nimport 'package:tabtaba/core/widgets/app_localizations_ext.dart';" + new_content[import_match.end():]
            else:
                new_content = "import 'package:tabtaba/l10n/app_localizations.dart';\nimport 'package:tabtaba/core/widgets/app_localizations_ext.dart';\n" + new_content

        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(new_content)
        modified_count += 1
        print(f"Modified {file_path}")

print(f"Modified {modified_count} files.")
