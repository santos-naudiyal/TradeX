part of 'orders_bloc.dart';

@freezed
sealed class OrdersEvent with _$OrdersEvent {
  const factory OrdersEvent.started() = OrdersStarted;
  const factory OrdersEvent.ordersUpdated(List<OrderEntity> orders) =
      _OrdersUpdated;
}
