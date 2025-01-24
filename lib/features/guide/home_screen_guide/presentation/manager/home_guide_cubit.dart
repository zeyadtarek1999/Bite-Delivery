import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_guide_state.dart';

class HomeGuideCubit extends Cubit<HomeGuideState> {
  HomeGuideCubit() : super(HomeGuideInitial());

  final List<Map<String, dynamic>> _orders = [];
  bool isActive = false;
  bool _isTextVisible = true;

  bool get isTextVisible => _isTextVisible;
  List<Map<String, dynamic>> get orders => isActive ? _orders : []; // Show orders only when active

  void loadOrders({List<Map<String, dynamic>>? additionalOrders}) {
    emit(HomeGuideLoading());
    Future.delayed(const Duration(seconds: 1), () {
      if (!isClosed) {
        // Clear the existing orders to avoid duplication
        _orders.clear();

        // Default list of orders
        _orders.addAll([
          {
            "name": "رامي الثبيت",
            "rating": 4.5,
            "destinations": [
              "الدرعية",
              "شارع التحلية",
              "البوليفارد",
              "الرياض Zoo"
            ],
            "participants": "2 بالغين، 2 أطفال",
            "date": "12/01/2025",
          },
          {
            "name": "عبد الله محمد",
            "rating": 4.8,
            "destinations": [
              "الرياض مول",
              "حدائق الملك فهد",
              "وادي حنيفة"
            ],
            "participants": "3 بالغين، 1 أطفال",
            "date": "15/01/2025",
          },
          {
            "name": "سالم الحربي",
            "rating": 4.2,
            "destinations": [
              "متحف الرياض",
              "الحديقة العامة",
              "الممشى"
            ],
            "participants": "4 بالغين، 1 أطفال",
            "date": "18/01/2025",
          },
        ]);

        // Add additional orders if provided
        if (additionalOrders != null) {
          _orders.addAll(additionalOrders);
        }

        // Emit the updated state
        emit(HomeGuideLoaded(orders: orders, isActive: isActive));
      }
    });
  }


  void toggleActivity() {
    if (!isClosed) {
      isActive = !isActive;
      emit(HomeGuideLoaded(orders: orders, isActive: isActive));
    }
  }
  void toggleTextVisibility() {
    if (!isClosed) {
      _isTextVisible = !_isTextVisible;
      emit(HomeGuideLoaded(orders: orders, isActive: isActive));
    }
  }
  @override
  Future<void> close() async {
     await super.close();
  }
}
