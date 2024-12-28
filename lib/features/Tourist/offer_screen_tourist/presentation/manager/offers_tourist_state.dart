part of 'offers_tourist_cubit.dart';

@immutable
abstract class OffersTouristState {}

class OffersTouristInitial extends OffersTouristState {}

class OffersTouristCategoryChanged extends OffersTouristState {
  final int index;
  OffersTouristCategoryChanged(this.index);
}

class OffersTouristPageChanged extends OffersTouristState {
  final int index;
  OffersTouristPageChanged(this.index);
}
