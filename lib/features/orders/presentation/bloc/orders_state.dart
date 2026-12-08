part of 'orders_bloc.dart';

@freezed
abstract class OrdersState with _$OrdersState {
  const factory OrdersState({
    @Default(true) bool isLoading,
    @Default(<OrderEntity>[]) List<OrderEntity> orders,
    String? errorMessage,
  }) = _OrdersState;
}
