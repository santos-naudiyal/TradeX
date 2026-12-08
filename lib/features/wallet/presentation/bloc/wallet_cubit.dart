import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/features/wallet/domain/repositories/wallet_repository.dart';

/// Reactive cubit exposing the user's persisted wallet balance.
class WalletCubit extends Cubit<int> {
  WalletCubit(this._repository)
      : super(AppConstants.defaultInitialWalletPaise) {
    _subscription = _repository.watchBalancePaise().listen(
      (balance) {
        if (!isClosed) emit(balance);
      },
    );
  }

  final WalletRepository _repository;
  StreamSubscription<int>? _subscription;

  Money get balanceMoney => Money(state);

  Future<void> refresh() async {
    final latest = await _repository.getBalancePaise();
    if (!isClosed) emit(latest);
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
