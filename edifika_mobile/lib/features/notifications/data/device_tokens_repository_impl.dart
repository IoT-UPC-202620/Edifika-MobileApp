import 'package:dio/dio.dart';

import '../../../core/config/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../domain/device_tokens_repository.dart';

class DeviceTokensRepositoryImpl implements DeviceTokensRepository {
  DeviceTokensRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<void> register({required int userId, required String token}) => guardApiCall(() async {
        await _dio.post<void>(ApiEndpoints.deviceTokens, data: {'userId': userId, 'token': token});
      });
}
