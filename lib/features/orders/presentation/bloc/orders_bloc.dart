import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/orders/domain/repositories/orders_repository.dart';

part 'orders_bloc.freezed.dart';
part 'orders_event.dart';
part 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc(this._repository) : super(const OrdersState()) {
    on<OrdersStarted>(_onStarted);
    on<_OrdersUpdated>(_onOrdersUpdated);
  }

  final OrdersRepository _repository;
  StreamSubscription<List<OrderEntity>>? _subscription;

  Future<void> _onStarted(
    OrdersStarted event,
    Emitter<OrdersState> emit,
  ) async {
    await _subscription?.cancel();
    final initial = await _repository.getOrders();
    emit(state.copyWith(isLoading: false, orders: initial, errorMessage: null));

    _subscription = _repository.watchOrders().listen(
      (items) {
        if (!isClosed) {
          add(OrdersEvent.ordersUpdated(items));
        }
      },
      onError: (_) {
        if (!isClosed) {
          emit(
            state.copyWith(
              isLoading: false,
              errorMessage: 'Failed to observe order history.',
            ),
          );
        }
      },
    );
  }

  void _onOrdersUpdated(
    _OrdersUpdated event,
    Emitter<OrdersState> emit,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        orders: event.orders,
        errorMessage: null,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
