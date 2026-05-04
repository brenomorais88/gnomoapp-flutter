import '../../../financial/domain/entities/account_occurrence.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_datasource.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._remoteDataSource);

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<List<AccountOccurrence>> getOccurrences() async {
    final models = await _remoteDataSource.getOccurrences();
    return models.map((model) => model.toEntity()).toList(growable: false);
  }
}
