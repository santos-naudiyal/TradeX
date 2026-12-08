/// Repository for reading and observing the singleton trading wallet.
abstract interface class WalletRepository {
  Future<int> getBalancePaise();
  Stream<int> watchBalancePaise();
}
