part of 'offers_guide_cubit.dart';

@immutable
abstract class OffersGuideState {}

class OffersGuideInitial extends OffersGuideState {}

class OffersGuideCategoryChanged extends OffersGuideState {
  final int index;
  OffersGuideCategoryChanged(this.index);
}

class OffersGuidePageChanged extends OffersGuideState {
  final int index;
  OffersGuidePageChanged(this.index);
}
