import '../entities/account.dart';
import '../repositories/account_repository.dart';

class GetAccounts {
  const GetAccounts(this._repository);

  final AccountRepository _repository;

  Future<List<Account>> call() {
    return _repository.getAccounts();
  }
}
