import '../entities/account_occurrence.dart';

abstract class OccurrenceRepository {
  Future<List<AccountOccurrence>> getOccurrences();
}
