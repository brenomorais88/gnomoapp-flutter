import '../../../financial/domain/entities/account_occurrence.dart';

abstract class HomeRepository {
  Future<List<AccountOccurrence>> getOccurrences();
}
