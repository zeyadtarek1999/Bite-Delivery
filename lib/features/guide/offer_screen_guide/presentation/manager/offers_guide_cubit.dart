import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:meta/meta.dart';
import 'package:satourz/generated/locale_keys.g.dart';

part 'offers_guide_state.dart';

class OffersGuideCubit extends Cubit<OffersGuideState> {
  OffersGuideCubit() : super(OffersGuideInitial());

  final List<String> categories = [
    LocaleKeys.accepted.tr(),
    LocaleKeys.pending.tr(),
    LocaleKeys.rejected.tr(),
  ];

  final Map<String, List<Map<String, dynamic>>> categorizedPlaces = {
  LocaleKeys.accepted.tr(): [
      {
        'title': 'شارع التحلية',
        'image': 'https://via.placeholder.com/150/1',
        'rating': 4.7,
        'destinations': ['الرياض مول', 'الدرعية'],
        'participants': '3 بالغين، طفل واحد',
        'date': '14/01/2025',
      },
      {
        'title': 'برج الرياض',
        'image': 'https://via.placeholder.com/150/2',
        'rating': 4.6,
        'destinations': ['برج الفيصلية', 'شارع التحلية'],
        'participants': '2 بالغين، 2 أطفال',
        'date': '15/01/2025',
      },
      {
        'title': 'البوليفارد',
        'image': 'https://via.placeholder.com/150/3',
        'rating': 4.8,
        'destinations': ['البوليفارد', 'وادي حنيفة'],
        'participants': '4 بالغين',
        'date': '16/01/2025',
      },
    ],
    LocaleKeys.pending.tr(): [
      {
        'title': 'منتزه الملك عبدالله',
        'image': 'https://via.placeholder.com/150/4',
        'rating': 4.5,
        'destinations': ['الحدائق العامة', 'المنتزه'],
        'participants': '2 بالغين',
        'date': '17/01/2025',
      },
      {
        'title': 'ZOO الرياض',
        'image': 'https://via.placeholder.com/150/5',
        'rating': 4.3,
        'destinations': ['ZOO الرياض', 'الرياض مول'],
        'participants': '3 بالغين، 2 أطفال',
        'date': '18/01/2025',
      },
    ],
    LocaleKeys.rejected.tr(): [
      {
        'title': 'مسجد الراجحي',
        'image': 'https://via.placeholder.com/150/7',
        'rating': 3.9,
        'destinations': ['مسجد الراجحي', 'الحدائق العامة'],
        'participants': '2 بالغين، 1 طفل',
        'date': '19/01/2025',
      },
      {
        'title': 'مسجد الإمام تركي',
        'image': 'https://via.placeholder.com/150/8',
        'rating': 4.0,
        'destinations': ['مسجد الإمام تركي', 'الدرعية'],
        'participants': '3 بالغين',
        'date': '20/01/2025',
      },
    ],
  };

  int currentIndex = 0;

  List<Map<String, dynamic>> get places =>
      categorizedPlaces[categories[currentIndex]] ?? [];

  void changeCategory(int index) {
    if (!isClosed) {
      currentIndex = index;
      emit(OffersGuideCategoryChanged(index));
    }
  }
}
