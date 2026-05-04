import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../financial/domain/entities/account_occurrence.dart';
import '../../data/datasources/home_remote_datasource.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../../domain/repositories/home_repository.dart';
import '../../domain/usecases/get_hello_usecase.dart';

final homeTitleProvider = Provider<String>((ref) => 'Gnomo');

final dioProvider = Provider<Dio>((ref) {
  return ApiClient().dio;
});

final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  return HomeRemoteDataSource(ref.watch(dioProvider));
});

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(ref.watch(homeRemoteDataSourceProvider));
});

final getOccurrencesUseCaseProvider = Provider<GetOccurrencesUseCase>((ref) {
  return GetOccurrencesUseCase(ref.watch(homeRepositoryProvider));
});

final homeOccurrencesProvider = FutureProvider<List<AccountOccurrence>>((ref) async {
  final useCase = ref.watch(getOccurrencesUseCaseProvider);
  return useCase();
});
