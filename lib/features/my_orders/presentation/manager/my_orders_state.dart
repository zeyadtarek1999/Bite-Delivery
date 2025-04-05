part of 'my_orders_cubit.dart';

@immutable
abstract class MyOrdersState {}

class MyOrdersInitial extends MyOrdersState {}

class MyOrdersLoading extends MyOrdersState {}

class MyOrdersLoaded extends MyOrdersState {
  final List<OrderEntity> orders;
  final PaginationEntity pagination;

  MyOrdersLoaded({required this.orders, required this.pagination});
}

class MyOrdersError extends MyOrdersState {
  final String error;

  MyOrdersError({required this.error});
}
class DeliveryOrdersLoading extends MyOrdersState {}

class DeliveryOrdersLoaded extends MyOrdersState {
  final List<OrderEntityDelivery> orders;

  DeliveryOrdersLoaded(this.orders);
}

class DeliveryOrdersError extends MyOrdersState {
  final String error;

  DeliveryOrdersError(this.error);
}
class CompleteOrderLoading extends MyOrdersState {}

class CompleteOrderSuccess extends MyOrdersState {}

class CompleteOrderError extends MyOrdersState {
  final String error;

  CompleteOrderError(this.error);
}