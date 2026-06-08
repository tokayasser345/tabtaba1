import os
import re

lib_dir = 'lib'

dart_files = []
for root, _, files in os.walk(lib_dir):
    for file in files:
        if file.endswith('.dart'):
            dart_files.append(os.path.join(root, file))

for file_path in dart_files:
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()

    new_content = content

    # Remove duplicate imports for app_localizations
    imports = re.findall(r"import 'package:tabtaba/l10n/app_localizations\.dart';\n?", new_content)
    if len(imports) > 1:
        # Keep only the first one
        first_idx = new_content.find("import 'package:tabtaba/l10n/app_localizations.dart';")
        # Remove all
        new_content = re.sub(r"import 'package:tabtaba/l10n/app_localizations\.dart';\n?", "", new_content)
        # Put back one at the top (or near other imports)
        import_match = re.search(r'^import .*?;', new_content, re.MULTILINE)
        if import_match:
            new_content = new_content[:import_match.end()] + "\nimport 'package:tabtaba/l10n/app_localizations.dart';" + new_content[import_match.end():]
        else:
            new_content = "import 'package:tabtaba/l10n/app_localizations.dart';\n" + new_content

    # Remove unused variable settings/settingsService
    new_content = re.sub(r"final (AppSettingsService )?_?settings(Service)? = AppSettingsService\(\);\s*\n?", "", new_content)
    new_content = re.sub(r"final _?settingsService = AppSettingsService\(\);\s*\n?", "", new_content)

    if new_content != content:
        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(new_content)
