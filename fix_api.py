import os
import re

files_to_fix = [
    'lib/features/auth/data/services/auth_service.dart',
    'lib/features/i_need_support/data/services/payment_service.dart',
    'lib/features/i_need_support/data/services/session_service.dart',
    'lib/features/i_need_support/data/services/therapist_service.dart',
    'lib/features/knowledge/data/services/knowledge_service.dart',
    'lib/features/patient/data/services/patient_service.dart',
    'lib/features/shared/data/services/chat_service.dart',
    'lib/features/shared/data/services/settings_service.dart'
]

def fix_file(filepath):
    if not os.path.exists(filepath):
        print(f"Skipping {filepath}, does not exist")
        return
        
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    # Remove unwanted imports
    content = re.sub(r"import 'package:dio/dio.dart';\n", "", content)
    content = re.sub(r"import 'package:tabtaba/core/api/api_response_helper.dart';\n", "", content)
    content = re.sub(r"import 'package:tabtaba/core/api/api_service.dart';\n", "", content)
    content = re.sub(r"import 'package:tabtaba/core/constants/api_constants.dart';\n", "", content)
    content = re.sub(r"import 'package:http/http.dart' as http;\n", "", content)
    content = re.sub(r"import 'dart:convert';\n", "", content)

    # Remove ApiService fields
    content = re.sub(r"final ApiService _apiService.*?;", "", content)
    content = re.sub(r"ApiService\? apiService", "", content)
    content = re.sub(r": _apiService = apiService \?\? ApiService\(\)", "", content)

    # Replace try/catch with mock data
    # We want to catch the whole method body and replace it.
    # Actually it's easier to just do regex to find all methods returning Future<...> and replace their bodies.
    
    # We will just write specific replacements for known methods since there aren't that many files.
    # Wait, an easier approach is to replace any `try { ... } on DioException catch (e) { ... }` block!
    
    # Let's replace the whole `try { ... return apiSuccess(data: response.data); } on DioException ...`
    # with `return {'success': true, 'data': {}};`
    
    content = re.sub(r"try\s*\{.*?\}\s*on\s*DioException\s*catch\s*\(e\)\s*\{.*?\}", r"await Future.delayed(const Duration(milliseconds: 300)); return {'success': true, 'data': {}};", content, flags=re.DOTALL)
    
    content = re.sub(r"try\s*\{.*?\}\s*catch\s*\(e\)\s*\{.*?\}", r"await Future.delayed(const Duration(milliseconds: 300)); return {'success': true, 'data': {}};", content, flags=re.DOTALL)

    # Replace any apiSuccess() with {'success': true...}
    content = re.sub(r"apiSuccess\(data:\s*(.*?)\)", r"{'success': true, 'data': \1}", content)
    content = re.sub(r"apiSuccess\(\)", r"{'success': true}", content)
    
    content = re.sub(r"apiFailureFromDio\(e\)", r"{'success': false}", content)

    content = content.replace("Future<ServiceResult>", "Future<Map<String, dynamic>>")

    # Specifically fix ChatService
    if "ChatService" in filepath:
        content = content.replace("return {'success': true, 'data': response.data};", "return {'success': true, 'data': {}};")
        
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)
    print(f"Fixed {filepath}")

for fp in files_to_fix:
    fix_file(fp)
