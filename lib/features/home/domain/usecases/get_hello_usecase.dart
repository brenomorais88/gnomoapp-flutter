import '../../../financial/domain/entities/account_occurrence.dart';
import '../repositories/home_repository.dart';

class GetOccurrencesUseCase {
  GetOccurrencesUseCase(this._repository);

  final HomeRepository _repository;

  Future<List<AccountOccurrence>> call() {
    return _repository.getOccurrences();
  }
}
