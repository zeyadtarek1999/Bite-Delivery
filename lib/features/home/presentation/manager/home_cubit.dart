import 'dart:developer';

import 'package:bakeDelivary/core/enum/alert_enum.dart';
import 'package:bakeDelivary/features/home/domain/entities/all_product_entity.dart';
import 'package:bakeDelivary/features/home/domain/use_cases/fetch_processing_orders_uc.dart';
import 'package:bakeDelivary/features/home/domain/use_cases/update_order_status_uc.dart';
import 'package:bakeDelivary/features/on_boarding/presentation/pages/on_boarding_screen.dart';
import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakeDelivary/app.dart';
import 'package:bakeDelivary/core/helpers/cart_sql.dart';
import 'package:bakeDelivary/core/helpers/shared_prefrences.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:bakeDelivary/features/addresses/domain/use_cases/get_user_address_uc.dart';
import 'package:bakeDelivary/features/addresses/presentation/widgets/add_new_address_bottom_sheet.dart';
import 'package:bakeDelivary/features/home/domain/entities/products_entity.dart';
import 'package:bakeDelivary/features/home/domain/use_cases/get_products_uc.dart';
import 'package:bakeDelivary/features/home/presentation/widgets/time_restriction_dialog_widget.dart';
import 'package:bakeDelivary/features/on_boarding/domain/entities/setting_entity.dart';
import 'package:bakeDelivary/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:meta/meta.dart';

import '../../../../core/app_constants/local_cache_keys.dart';
import '../../../../core/services/alert_service.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../../addresses/domain/entities/user_address_entity.dart';
import '../../../home_layout/presentation/pages/home_layout.dart';
import '../../../my_orders/domain/use_cases/fetch_my_order_delivery_uc.dart';
import '../../../on_boarding/domain/use_cases/get_setting_data_uc.dart';
import '../../domain/entities/branch_entity.dart';
import '../../domain/entities/process_order_entity.dart';
import '../../domain/use_cases/fetch_manager_orders_uc.dart';
import '../../domain/use_cases/fetch_owner_branches_uc.dart';
import '../../domain/use_cases/fetch_owner_orders_uc.dart';
import '../pages/delivery_track_map_screen.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetProductsUseCase getProductsUseCase;
  final GetUserAddressesUseCase getUserAddressesUseCase;
  final GetSettingsUseCase getSettingsUseCase;
  final FetchProcessingOrdersUseCase fetchProcessingOrdersUseCase;
  final UpdateOrderStatusUseCase updateOrderStatusUseCase;
  final FetchOwnerOrdersUseCase fetchOwnerOrdersUseCase;
  final FetchOwnerBranchesUseCase fetchOwnerBranchesUseCase;
  final FetchManagerOrdersUseCase fetchManagerOrdersUseCase;
  final FetchMyDeliveryOrdersUseCase fetchMyDeliveryOrdersUseCase;

  HomeCubit({
    required this.getProductsUseCase,
    required this.getUserAddressesUseCase,
    required this.getSettingsUseCase,
    required this.updateOrderStatusUseCase,
    required this.fetchProcessingOrdersUseCase,
    required this.fetchOwnerOrdersUseCase,
    required this.fetchOwnerBranchesUseCase,
    required this.fetchManagerOrdersUseCase,
    required this.fetchMyDeliveryOrdersUseCase,
  }) : super(HomeInitial());

  final CartDatabaseService cartDatabase = getIt<CartDatabaseService>();

  List<CategoryWithProductsEntity> allProducts = [];
  List<UserAddressEntity> userAddresses = [];

  Map<String, bool> addedToCart = {};
  bool isOrderAllowed = true;

  Future<void> fetchProducts() async {
    emit(HomeLoading());

    try {
      final products = await getProductsUseCase.call();
      allProducts = products;

      await _checkCartForProducts(products);

      emit(HomeLoaded(products));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _checkCartForProducts(
      List<CategoryWithProductsEntity> products) async {
    final cartProducts = await cartDatabase.getAllCartProducts();

    for (var category in products) {
      for (var product in category.products) {
        final isInCart = cartProducts.any((cartProduct) =>
        cartProduct.id == product.id);
        addedToCart[product.id.toString()] = isInCart;
      }
    }
  }

  Future<void> toggleAddToCart(ProductEntity product,
      BuildContext context) async {
    final productId = product.id.toString();

    if (!isOrderAllowed) {
      showTimeRestrictionDialog(context);
      return;
    }

    final isInCart = addedToCart[productId] ?? false;
    addedToCart[productId] = !isInCart;

    if (!isInCart) {
      await cartDatabase.insertProduct(product);
    } else {
      await cartDatabase.deleteProduct(product.id);
    }

    emit(HomeProductUpdated());
  }

  Future<void> checkOrderTime() async {
    isOrderAllowed = await canPlaceOrder();
    emit(HomeLoaded([]));
  }

  String? dayStart;
  String? dayEnd;
  late DateTime startTime;
  late DateTime endTime;

  Future<bool> canPlaceOrder() async {
    try {
      // Fetch dayStart and dayEnd from cache
      dayStart =
      await getIt<CacheHelper>().getData(key: AppLocalCacheKey.dayStart);
      dayEnd = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.dayEnd);

      if (dayStart == null || dayEnd == null) {
        log(
            " dayStart or dayEnd is null: dayStart=$dayStart, dayEnd=$dayEnd");
        return false;
      }

      final now = DateTime.now();
      startTime = _combineDateAndTime(now, dayStart!);
      final endTimeRaw = _combineDateAndTime(now, dayEnd!);

      endTime = endTimeRaw.isBefore(startTime)
          ? endTimeRaw.add(Duration(days: 1))
          : endTimeRaw;

      log(" now: $now");
      log(" startTime: $startTime");
      log(" endTime: $endTime");

      final allowed = now.isAfter(startTime) && now.isBefore(endTime);
      log(" isOrderAllowed: $allowed");
      return allowed;
    } catch (e) {
      log(" Error checking order time: $e");
      return false;
    }
  }
  List<OrderDetailsEntity> ownerOrders = [];

  Future<void> fetchOwnerOrders({
    required int branchId,
    required List<String> status,
  }) async {
    emit(HomeLoading());
    try {
      final orders = await fetchOwnerOrdersUseCase(
        branchId: branchId,
        status: status,
      );

      ownerOrders = orders;
      emit(HomeLoaded([]));
    } catch (e) {
      emit(HomeError('Failed to fetch owner orders: $e'));
    }
  }

  // Helper function to combine date and time
  DateTime _combineDateAndTime(DateTime date, String timeString) {
    final timeParts = timeString.split(':');
    final hours = int.parse(timeParts[0]);
    final minutes = int.parse(timeParts[1]);
    return DateTime(date.year, date.month, date.day, hours, minutes);
  }


  void showTimeRestrictionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const TimeRestrictionDialog();
      },
    );
  }


  Future<void> fetchUserAddresses(BuildContext context) async {
    try {
      final addresses = await getUserAddressesUseCase.execute();
      userAddresses = addresses;

      if (userAddresses.isEmpty) {
        showNoAddressesBottomSheet(context);
      }
      emit(HomeLoaded([]));
    } catch (e) {
      emit(HomeError('Failed to fetch addresses: $e'));
    }
  }

  void showNoAddressesBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: AppColors.white,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.r),
        ),
      ),
      builder: (BuildContext context) {
        return AddNewAddressBottomSheet(userAddresses: userAddresses,);
      },
    );
  }

  SettingsEntity? settingsEntity;

  Future<void> fetchSettings() async {
    try {
      // Emit loading state while fetching the settings
      emit(HomeLoading());

      // Fetch settings entity using the use case
      settingsEntity = await getSettingsUseCase();

      if (settingsEntity != null) {
        // Log successful settings fetch
        log('[OnBoarding] Settings fetched: Banner Image - ${settingsEntity!
            .bannerImage}');
        log(
            '[OnBoarding] Settings fetched: Product List Text (EN) - ${settingsEntity!
                .productListTextEn}');

        // Save the settings in local cache
        await _saveSettingsToCache(settingsEntity!);

        // Emit HomeLoaded state with an empty list (as per your original code)
        emit(HomeLoaded([]));

        // Check if orders can be placed based on the fetched settings
        // await checkOrderTime();
      } else {
        // Log and emit error state if settings are null
        log('[OnBoarding] Settings data is null');
        emit(HomeError('Settings data is null'));
      }
    } catch (error, stackTrace) {
      // Log error and stack trace in case of failure
      log(
          '[OnBoarding] Failed to fetch settings data: $error\nStackTrace: $stackTrace');
      emit(HomeError(error.toString()));
    }
  }

// Method to save settings in cache
  Future<void> _saveSettingsToCache(SettingsEntity settings) async {
    try {
      await getIt<CacheHelper>().saveData(
          key: AppLocalCacheKey.dayStart, val: settings.dayStart);
      await getIt<CacheHelper>().saveData(
          key: AppLocalCacheKey.dayEnd, val: settings.dayEnd);
      await getIt<CacheHelper>().saveData(
          key: AppLocalCacheKey.minimumOrder, val: settings.minimumOrder);
      log('[OnBoarding] Settings saved to cache successfully');
    } catch (error) {
      log('[OnBoarding] Error saving settings to cache: $error');
    }
  }

  Future<void> checkRoleAndNavigate(BuildContext context) async {
    // Fetch the role from cache
    String? role = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.role);

    print("Fetched role: $role");

    if (role == 'client') {
      print("Role is 'client', clearing data and showing toast.");

      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.role);
      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.token);
      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.userId);

       Fluttertoast.showToast(
        msg: "This app is for delivery or manager only.",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );

         Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => OnBoardingScreen()),
              (route) => false,
        );
      } else {
        print("Context is no longer valid.");
      }

  }
  List<OrderDetailsEntity> processingOrders = [];

  // Future<void> fetchProcessingOrders() async {
  //   emit(HomeLoading());
  //   try {
  //     // Call the use case to fetch processing orders
  //     final orders = await fetchProcessingOrdersUseCase.call();
  //     processingOrders = orders;
  //
  //     emit(HomeLoaded([])); // Emit loaded state, or update with the orders if needed
  //   } catch (e) {
  //     emit(HomeError('Failed to fetch processing orders: $e'));
  //   }
  // }

  Future<void> updateOrderStatusToShipped({
    required int orderId,
    required double orderLatitude,
    required double orderLongitude,
    required OrderDetailsEntity order,
    required BuildContext context,
  }) async {
    emit(HomeLoading());

    try {
      await updateOrderStatusUseCase.execute(orderId);

      Fluttertoast.showToast(
        msg: LocaleKeys.orderStartedShipping.tr(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 14.0,
      );
print('orderId: $orderId, orderLatitude: $orderLatitude, orderLongitude: $orderLongitude');
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => DeliveryTrackScreen(
         order: order,
          ),
        ),
      );

      emit(OrderStatusUpdated());
    } catch (e) {

      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 14.0,
      );
      emit(HomeError('$e'));
      fetchOrdersAccordingToRole(myOrdersOnly: true);

    }
  }
  List<BranchOwnerEntity> ownerBranches = [];

  Future<void> fetchOwnerBranches() async {
    emit(HomeLoading());
    try {
      final branches = await fetchOwnerBranchesUseCase();

      ownerBranches = branches;

       emit(HomeBranchesLoaded(branches));
    } catch (e) {
      emit(HomeError('Failed to fetch owner branches: $e'));
    }
  }

  BranchOwnerEntity? selectedBranch;

  void setSelectedBranch(BranchOwnerEntity branch) async {
    selectedBranch = branch;
    emit(HomeLoading());
    try {
      processingOrders = await fetchOwnerOrdersUseCase(
        branchId: branch.id,
        status: ['processing', 'shipped'],
      );
      emit(HomeLoaded([]));
      emit(HomeOrdersLoaded(processingOrders));
    } catch (e) {
      emit(HomeError('Failed to fetch orders: $e'));
    }
  }

  List<OrderDetailsEntity> managerOrders = [];

  Future<void> fetchManagerOrders() async {
    emit(HomeLoading());
    try {
      final orders = await fetchManagerOrdersUseCase(
        status: ['processing', 'shipped'],
      );
      managerOrders = orders;
      emit(HomeLoaded([]));
    } catch (e) {
      emit(HomeError('Failed to fetch manager orders: $e'));
    }
  }
  Future<void> fetchOrdersAccordingToRole({bool myOrdersOnly = false}) async {
    emit(HomeLoading());

    try {
      final role = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.role);
      log(' Current role: $role');

      final statuses = myOrdersOnly ? ['completed'] : ['processing', 'shipped'];

      if (role == 'owner') {
        final branches = await fetchOwnerBranchesUseCase();
        if (branches.isNotEmpty) {
          final branchId = branches.first.id;
          final orders = await fetchOwnerOrdersUseCase(
            branchId: branchId,
            status: statuses,
          );
          ownerOrders = orders;
        } else {
          emit(HomeError('No branches found for owner.'));
          return;
        }
      } else if (role == 'manager') {
        final orders = await fetchManagerOrdersUseCase(
          status: statuses,
        );
        managerOrders = orders;
      } else if (role == 'delivery') {
        if (myOrdersOnly == true) {
          final orders = await fetchMyDeliveryOrdersUseCase.execute();
          processingOrders = orders;
        } else {
          final orders = await fetchProcessingOrdersUseCase();
          processingOrders = orders;
        }
      }
      else {
        emit(HomeError(' $role'));
        return;
      }

      emit(HomeLoaded([]));
    } catch (e, stack) {
      log(' $e\n$stack');
      emit(HomeError('Failed to fetch orders: $e'));
    }
  }

}