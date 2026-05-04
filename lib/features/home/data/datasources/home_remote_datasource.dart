import 'package:dio/dio.dart';

import '../../../../core/error/app_exception.dart';
import '../models/account_occurrence_model.dart';

class HomeRemoteDataSource {
  HomeRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<AccountOccurrenceModel>> getOccurrences() async {
    try {
      final response = await _dio.get<dynamic>('/ocorrencias');

      if (response.data is! List) {
        throw const InvalidResponseException();
      }

      final rawList = response.data as List<dynamic>;
      return rawList
          .map((item) {
            if (item is! Map<String, dynamic>) {
              throw const InvalidResponseException();
            }
            return AccountOccurrenceModel.fromJson(item);
          })
          .toList(growable: false);
    } on DioException catch (exception) {
      if (exception.type == DioExceptionType.connectionTimeout ||
          exception.type == DioExceptionType.receiveTimeout ||
          exception.type == DioExceptionType.sendTimeout) {
        throw const TimeoutException();
      }

      throw const NetworkException();
    } on FormatException {
      throw const InvalidResponseException();
    } on ArgumentError {
      throw const InvalidResponseException();
    }
  }
}
