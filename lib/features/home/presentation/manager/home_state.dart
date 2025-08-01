part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
 final List<CategoryWithProductsEntity> products;

 HomeLoaded(this.products);
}
class HomeOrdersLoaded extends HomeState {
 final List<OrderDetailsEntity> orders;

 HomeOrdersLoaded(this.orders);
}

class HomeError extends HomeState {
 final String message;

 HomeError(this.message);
}

class HomeProductUpdated extends HomeState {}
class HomeTimeChecked extends HomeState {}
class OrderStatusUpdated extends HomeState {}
class HomeBranchesLoaded extends HomeState {
 final List<BranchOwnerEntity> branches;

 HomeBranchesLoaded(this.branches);
}
