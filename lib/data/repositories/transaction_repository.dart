import 'package:flix_by/app/app.dart';
import 'package:flix_by/domain/domain.dart';

abstract interface class TransactionRepository {
  Future<Result<Transaction>> createTransaction({
    required Transaction transaction,
  });
  Future<Result<List<Transaction>>> getUserTransactions({required String uid});
}
