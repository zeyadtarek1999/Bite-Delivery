import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'offers_tourist_state.dart';

class OffersTouristCubit extends Cubit<OffersTouristState> {
  OffersTouristCubit() : super(OffersTouristInitial());

  final List<String> categories = [
    'ترفيهي',
    'ثقافي',
    'ديني',
    'ثقافي',
    'ديني',
    'ثقافي',
    'ديني',
    'علاجي'
  ];

  final Map<String, List<Map<String, String>>> categorizedPlaces = {
    'ترفيهي': [
      {'title': 'شارع التحلية', 'image': 'https://via.placeholder.com/150/1'},
      {'title': 'برج الرياض', 'image': 'https://via.placeholder.com/150/2'},
      {'title': 'البوليفارد', 'image': 'https://via.placeholder.com/150/3'},
    ],
    'ثقافي': [
      {
        'title': 'منتزه الملك عبدالله',
        'image': 'https://via.placeholder.com/150/4'
      },
      {'title': 'ZOO الرياض', 'image': 'https://via.placeholder.com/150/5'},
      {'title': 'الدرعية', 'image': 'https://via.placeholder.com/150/6'},
    ],
    'ديني': [
      {'title': 'مسجد الراجحي', 'image': 'https://via.placeholder.com/150/7'},
      {'title': 'مسجد الإمام تركي', 'image': 'https://via.placeholder.com/150/8'},
    ],
    'علاجي': [
      {'title': 'مركز الحياة', 'image': 'https://via.placeholder.com/150/9'},
      {'title': 'منتجع الصحة', 'image': 'https://via.placeholder.com/150/10'},
    ],
  };

  int currentIndex = 0;

  List<Map<String, String>> get places =>
      categorizedPlaces[categories[currentIndex]] ?? [];

  void changeCategory(int index) {
    if (!isClosed) {
       currentIndex = index;
      emit(OffersTouristCategoryChanged(index));
    }
  }
}
