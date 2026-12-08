import 'package:tradex/features/orders/domain/entities/order_entity.dart';

abstract interface class OrdersRepository {
  Stream<List<OrderEntity>> watchOrders();
  Future<List<OrderEntity>> getOrders();
}
