import '../entities/account_occurrence.dart';
import '../repositories/occurrence_repository.dart';

class GetOccurrences {
  const GetOccurrences(this._repository);

  final OccurrenceRepository _repository;

  Future<List<AccountOccurrence>> call() {
    return _repository.getOccurrences();
  }
}
