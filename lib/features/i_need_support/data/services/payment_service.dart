import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import 'package:dio/dio.dart';

class PaymentService {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> getPlans() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.checkoutPlans);
      return {'success': response.statusCode == 200, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': e.message};
    }
  }

  Future<Map<String, dynamic>> checkout({
    required int patientId,
    required int planId,
    required String paymentMethod,
  }) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.checkout,
        data: {
          'patientId': patientId,
          'planId': planId,
          'paymentMethod': paymentMethod,
        },
      );
      return {'success': response.statusCode == 200, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': e.message};
    }
  }

  Future<Map<String, dynamic>> vodafonePay(Map<String, dynamic> data) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.vodafonePay,
        data: data,
      );
      return {'success': response.statusCode == 200, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': e.message};
    }
  }

  Future<Map<String, dynamic>> fawryPay(Map<String, dynamic> data) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.fawryPay,
        data: data,
      );
      return {'success': response.statusCode == 200, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': e.message};
    }
  }
}
