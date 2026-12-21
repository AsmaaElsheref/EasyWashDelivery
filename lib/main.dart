import 'package:app/features/address/data/address_repo/address_repo_impl.dart';
import 'package:app/features/address/presentation/manager/get_address_by_id_cubit/get_address_by_id_cubit.dart';
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/presentation/manager/delete_delivery_cubit/delete_delivery_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/pickup_from_laundry_cubit/pickup_from_laundry_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/upload_delivery_image_cubit/upload_delivery_image_state.dart';
import 'package:app/pages/home_page.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'dart:ui' as ui;
import 'core/app_localizations.dart';
import 'core/app_settings.dart';
import 'core/constants/constants.dart';
import 'core/data_provider/local/cache_helper.dart';
import 'core/data_provider/remote/dio_helper.dart';
import 'core/services/service_locator.dart';
import 'core/theme.dart';
import 'core/utils/restart_app_widget.dart';
import 'features/auth/data/repos/auth_repo_impl.dart';
import 'features/auth/presentation/manager/generate_code_cubit/generate_code_cubit.dart';
import 'features/auth/presentation/manager/login_cubit/login_cubit.dart';
import 'features/auth/presentation/manager/message_file_upload_cubit/message_file_upload_cubit.dart';
import 'features/auth/presentation/manager/verify_code_cubit/verify_code_cubit.dart';
import 'features/auth/presentation/views/login_page.dart';
import 'features/branch/data/repos/branch_repos/branch_repo_impl.dart';
import 'features/branch/presentation/manager/delete_branch_by_id_cubit/delete_branch_by_id_cubit.dart';
import 'features/branch/presentation/manager/get_branch_by_id_cubit/get_branch_by_id_cubit.dart';
import 'features/branch/presentation/manager/insert_branch_cubit/insert_branch_cubit.dart';
import 'features/branch/presentation/manager/update_branch_cubit/update_branch_cubit.dart';
import 'features/branch_service/data/repos/branch_service_repos/branch_service_repo_impl.dart';
import 'features/branch_service/presentation/manager/delete_branch_service_cubit/delete_branch_service_cubit.dart';
import 'features/branch_service/presentation/manager/branch_services_by_service_cubit/branch_services_by_service_cubit.dart';
import 'features/branch_service/presentation/manager/get_all_branch_service_cubit/get_all_branch_service_cubit.dart';
import 'features/branch_service/presentation/manager/paged_branch_services_cubit/paged_branch_services_cubit.dart';
import 'features/branch_service/presentation/manager/get_branch_service_by_id_cubit/get_branch_service_by_id_cubit.dart';
import 'features/branch_service/presentation/manager/get_branch_service_count_cubit/get_branch_service_count_cubit.dart';
import 'features/branch_service/presentation/manager/insert_branch_service_cubit/insert_branch_service_cubit.dart';
import 'features/branch_service/presentation/manager/update_branch_service_cubit/update_branch_service_cubit.dart';
import 'features/delivery_process/data/delivery_process_repo/delivery_process_repo_impl.dart';
import 'features/delivery_process/presentation/manager/cancel_delivery_process_cubit/cancel_delivery_process_cubit.dart';
import 'features/delivery_process/presentation/manager/deliver_to_client_cubit/deliver_to_client_cubit.dart';
import 'features/delivery_process/presentation/manager/deliver_to_laundry_cubit/deliver_to_laundry_cubit.dart';
import 'features/delivery_process/presentation/manager/completed_deliveries_cubit/completed_deliveries_cubit.dart';
import 'features/delivery_process/presentation/manager/my_deliveries_cubit/my_deliveries_cubit.dart';
import 'features/delivery_process/presentation/manager/available_orders_cubit/available_orders_cubit.dart';
import 'features/delivery_process/presentation/manager/paged_deliveries_cubit/paged_deliveries_cubit.dart';
import 'features/delivery_process/presentation/manager/running_deliveries_cubit/running_deliveries_cubit.dart';
import 'features/delivery_process/presentation/manager/get_delivery_cubit/get_delivery_cubit.dart';
import 'features/delivery_process/presentation/manager/delivery_by_order_cubit/delivery_by_order_cubit.dart';
import 'features/delivery_process/presentation/manager/delivery_count_cubit/delivery_count_cubit.dart';
import 'features/delivery_process/presentation/manager/delivery_details_cubit/delivery_details_cubit.dart';
import 'features/delivery_process/presentation/manager/get_representive_statics_cubit/get_representive_statics_cubit.dart';
import 'features/delivery_process/presentation/manager/add_delivery_with_id_cubit/add_delivery_with_id_cubit.dart';
import 'features/delivery_process/presentation/manager/insert_delivery_process_cubit/insert_delivery_process_cubit.dart';
import 'features/delivery_process/presentation/manager/add_my_delivery_with_id_cubit/add_my_delivery_with_id_cubit.dart';
import 'features/delivery_process/presentation/manager/add_my_delivery_cubit/add_my_delivery_cubit.dart';
import 'features/delivery_process/presentation/manager/add_delivery_image_cubit/add_delivery_image_cubit.dart';
import 'features/delivery_process/presentation/manager/add_receipt_image_cubit/add_receipt_image_cubit.dart';
import 'features/delivery_process/presentation/manager/pickup_from_client_cubit/pickup_from_client_cubit.dart';
import 'features/delivery_process/presentation/manager/update_delivery_process_cubit/update_delivery_process_cubit.dart';
import 'features/delivery_process/presentation/manager/upload_delivery_image_cubit/upload_delivery_image_cubit.dart';
import 'features/delivery_process/presentation/manager/upload_receipt_image_cubit/upload_receipt_image_cubit.dart';
import 'features/profile/data/profile_repo/profile_repo_impl.dart';
import 'features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import 'features/order/data/repos/order_repo_impl.dart';
import 'features/order/presentation/manager/delete_order_by_id_cubit/delete_order_by_id_cubit.dart';
import 'features/order/presentation/manager/get_all_order_cubit/get_all_order_cubit.dart';
import 'features/order/presentation/manager/get_all_order_for_current_user_cubit/get_all_order_cubit.dart';
import 'features/order/presentation/manager/get_all_order_item_by_order_id_cubit/get_all_order_item_by_order_id_cubit.dart';
import 'features/order/presentation/manager/get_order_by_id_cubit/get_order_by_id_cubit.dart';
import 'features/order/presentation/manager/insert_order_cubit/insert_order_cubit.dart';
import 'features/order/presentation/manager/add_my_order_with_id_cubit/add_my_order_with_id_cubit.dart';
import 'features/order/presentation/manager/add_my_order_cubit/add_my_order_cubit.dart';
import 'features/order/presentation/manager/add_order_with_items_id_cubit/add_order_with_items_id_cubit.dart';
import 'features/order/presentation/manager/add_order_with_items_cubit/add_order_with_items_cubit.dart';
import 'features/order/presentation/manager/update_order_cubit/update_order_cubit.dart';
import 'pages/login_page.dart';

/*void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تعيين اتجاه النص بناءً على اللغة الافتراضية
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppSettings(),
      child: const LaundryDeliveryApp(),
    ),
  );
}

class LaundryDeliveryApp extends StatelessWidget {
  const LaundryDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appSettings = Provider.of<AppSettings>(context);
    return   ScreenUtilInit(
        designSize: const Size(390, 844), // ✔ typical mobile size
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MultiBlocProvider(
              providers: [
                /*BlocProvider(create: (_) => ServiceCubit()),
        BlocProvider(create: (_) => CartCubit()),*/
               /* BlocProvider(create: (_) => ThemeCubit()),
                BlocProvider(create: (_) => LanguageCubit()),*/
                /// Auth Providers
                /*BlocProvider(
                    create: (context) =>
                        SignUpCubit(getIt.get<AuthRepoImpl>())),*/
                BlocProvider(
                    create: (context) =>
                        LoginCubit(getIt.get<AuthRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GenerateCodeCubit(getIt.get<AuthRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        VerifyDeliveryCodeCubit(getIt.get<AuthRepoImpl>())),
                /*/// Branch Providers
                BlocProvider(
                    create: (context) =>
                        GetAllBranchCubit(getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetAllBranchByServiceIdCubit(getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetLaundryByBranchIdCubit(getIt.get<BranchRepoImpl>())),

                BlocProvider(
                    create: (context) =>
                        GetBranchByIdCubit(getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertBranchCubit(getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateBranchCubit(getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteBranchByIdCubit(
                        getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetBranchCountCubit(getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedBranchCubit(
                        getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetBranchCountByLocationCubit(getIt.get<BranchRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedBranchByLocationCubit(
                        getIt.get<BranchRepoImpl>())),
                /// Branch Service Providers
                BlocProvider(
                    create: (context) =>
                        GetAllBranchServiceCubit(getIt.get<BranchServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetAllBranchServiceByServiceIdCubit(getIt.get<BranchServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetBranchServiceByIdCubit(getIt.get<BranchServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertBranchServiceCubit(getIt.get<BranchServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateBranchServiceCubit(getIt.get<BranchServiceRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteBranchServiceByIdCubit(
                        getIt.get<BranchServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetBranchServiceCountCubit(getIt.get<BranchServiceRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedBranchServiceCubit(
                        getIt.get<BranchServiceRepoImpl>())),
                /// MostOrdered  Providers
                BlocProvider(
                    create: (context) =>
                        GetAllMostOrderedCubit(getIt.get<MostOrderedRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetMostOrderedByIdCubit(getIt.get<MostOrderedRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertMostOrderedCubit(getIt.get<MostOrderedRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateMostOrderedCubit(getIt.get<MostOrderedRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteMostOrderedByIdCubit(
                        getIt.get<MostOrderedRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetMostOrderedCountCubit(getIt.get<MostOrderedRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetMostOrderedCountForCurrentUserCubit(getIt.get<MostOrderedRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedMostOrderedCubit(
                        getIt.get<MostOrderedRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedMostOrderedForCurrentUserCubit(
                        getIt.get<MostOrderedRepoImpl>())),
                /// Category Providers
                BlocProvider(
                    create: (context) =>
                        GetAllCategoryCubit(getIt.get<CategoryRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCategoryByIdCubit(getIt.get<CategoryRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertCategoryCubit(getIt.get<CategoryRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateCategoryCubit(getIt.get<CategoryRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteCategoryByIdCubit(
                        getIt.get<CategoryRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCategoryCountCubit(getIt.get<CategoryRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedCategoryCubit(
                        getIt.get<CategoryRepoImpl>())),
                /// Banner Providers
                BlocProvider(
                    create: (context) =>
                        GetActiveBannerCubit(getIt.get<BannerRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetBannerByIdCubit(getIt.get<BannerRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertBannerCubit(getIt.get<BannerRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateBannerCubit(getIt.get<BannerRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteBannerByIdCubit(
                        getIt.get<BannerRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetBannerCountCubit(getIt.get<BannerRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedBannerCubit(
                        getIt.get<BannerRepoImpl>())),
                BlocProvider(
                    create: (context) => GetBannersByCategoryCubit(
                        getIt.get<BannerRepoImpl>())),

                /// Category Banner Providers
                BlocProvider(
                    create: (context) =>
                        GetActiveCategoryBannerCubit(getIt.get<CategoryBannerRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCategoryBannerByIdCubit(getIt.get<CategoryBannerRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertCategoryBannerCubit(getIt.get<CategoryBannerRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateCategoryBannerCubit(getIt.get<CategoryBannerRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteCategoryBannerByIdCubit(
                        getIt.get<CategoryBannerRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCategoryBannerCountCubit(getIt.get<CategoryBannerRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedCategoryBannerCubit(
                        getIt.get<CategoryBannerRepoImpl>())),
                /// Piece Type Providers
                BlocProvider(
                    create: (context) =>
                        GetAllPieceTypeCubit(getIt.get<PieceTypeRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetPieceTypeByIdCubit(getIt.get<PieceTypeRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertPieceTypeCubit(getIt.get<PieceTypeRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdatePieceTypeCubit(getIt.get<PieceTypeRepoImpl>())),
                BlocProvider(
                    create: (context) => DeletePieceTypeByIdCubit(
                        getIt.get<PieceTypeRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetPieceTypeCountCubit(getIt.get<PieceTypeRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedPieceTypeCubit(
                        getIt.get<PieceTypeRepoImpl>())),
                /// MainSection
                BlocProvider(
                    create: (context) =>
                        GetAllMainSectionCubit(getIt.get<MainSectionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetMainSectionByIdCubit(getIt.get<MainSectionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertMainSectionCubit(getIt.get<MainSectionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateMainSectionCubit(getIt.get<MainSectionRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteMainSectionByIdCubit(
                        getIt.get<MainSectionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetMainSectionCountCubit(getIt.get<MainSectionRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedMainSectionCubit(
                        getIt.get<MainSectionRepoImpl>())),
                /// Laundry Providers
                BlocProvider(
                    create: (context) =>
                        GetAllLaundryCubit(getIt.get<LaundryRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetLaundryByIdCubit(getIt.get<LaundryRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertLaundryCubit(getIt.get<LaundryRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateLaundryCubit(getIt.get<LaundryRepoImpl>())),
                ///  Order Providers
                BlocProvider(
                    create: (context) =>
                        GetAllOrderCubit(getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetOrderByIdCubit(getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertOrderCubit(getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateOrderCubit(getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteOrderByIdCubit(
                        getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllOrderForCurrentUserCubit(
                        getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllOrderForCurrentUserCubit(
                        getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) => InsertOrderAndReturnIdForCurrentUserCubit(
                        getIt.get<OrderRepoImpl>())),

                BlocProvider(
                    create: (context) => InsertOrderForCurrentUserCubit(
                        getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) =>InsertOrderWithItemsForCurrentUserCubit
                      (
                        getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) => InsertOrderWithItemsAndReturnIdForCurrentUserCubit(
                        getIt.get<OrderRepoImpl>())),
                /// OrderItem Providers
                BlocProvider(create:
                    (context) => GetAllOrderItemByOrderIdCubit(getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetOrderItemByIdCubit(getIt.get<OrderRepoImpl>())),

                BlocProvider(
                    create: (context) =>
                        DeleteOrderItemByIdCubit(getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        DeleteOrderItemRangeCubit(getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertOrderItemCubit(getIt.get<OrderRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateOrderItemCubit(getIt.get<OrderRepoImpl>())),
                ///  Favourite Laundry Providers
                BlocProvider(
                    create: (context) =>
                        GetAllFavouriteLaundryCubit(getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetFavouriteLaundryByIdCubit(getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertFavouriteLaundryCubit(getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateFavouriteLaundryCubit(getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteFavouriteLaundryByIdCubit(
                        getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllFavouriteLaundryForCurrentUserCubit(
                        getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) => InsertFavouriteLaundryForCurrentUserCubit(
                        getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        DeleteFavouriteLaundryRangeCubit(getIt.get<FavouriteRepoImpl>())),
                ///  Favourite Piece Providers
                BlocProvider(
                    create: (context) =>
                        GetAllFavouritePieceCubit(getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetFavouritePieceByIdCubit(getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertFavouritePieceCubit(getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateFavouritePieceCubit(getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteFavouritePieceByIdCubit(
                        getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllFavouritePieceForCurrentUserCubit(
                        getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) => InsertFavouritePieceForCurrentUserCubit(
                        getIt.get<FavouriteRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        DeleteFavouritePieceRangeCubit(getIt.get<FavouriteRepoImpl>())),
                ///  Rating Providers
                BlocProvider(
                    create: (context) =>
                        GetAllRatingCubit(getIt.get<RatingRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetRatingByIdCubit(getIt.get<RatingRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetRatingByBranchIdForCurrentUserCubit(getIt.get<RatingRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertRatingCubit(getIt.get<RatingRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateRatingCubit(getIt.get<RatingRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteRatingByIdCubit(
                        getIt.get<RatingRepoImpl>())),
                /*BlocProvider(
              create: (context) => GetAllRatingForCurrentUserCubit(
                  getIt.get<FavouriteRepoImpl>())),*/
                BlocProvider(
                    create: (context) => InsertRatingForCurrentUserCubit(
                        getIt.get<RatingRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        DeleteRatingRangeCubit(getIt.get<RatingRepoImpl>())),
                /*BlocProvider(
            create: (context) =>
                GetOrderCountCubit(getIt.get<CategoryRepoImpl>())),
        BlocProvider(
            create: (context) => GetAllPaginatedCategoryCubit(
                getIt.get<CategoryRepoImpl>())),*/
                /// Company Providers
                BlocProvider(
                    create: (context) =>
                        GetAllCompanyCubit(getIt.get<CompanyRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCompanyByIdCubit(getIt.get<CompanyRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertCompanyCubit(getIt.get<CompanyRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateCompanyCubit(getIt.get<CompanyRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteCompanyByIdCubit(
                        getIt.get<CompanyRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCompanyCountCubit(getIt.get<CompanyRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedCompanyCubit(
                        getIt.get<CompanyRepoImpl>())),
                /// Service Providers
                BlocProvider(
                    create: (context) =>
                        GetAllServiceCubit(getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetServiceByIdCubit(getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertServiceCubit(getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateServiceCubit(getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteServiceByIdCubit(
                        getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetServiceCountCubit(getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetServiceCountByCategoryIdCubit(getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedServiceCubit(
                        getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllServiceItemsByBranchIdAndMainSectionIdAndServiceIdCubit(
                        getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllServiceByBranchIdAndMainSectionIdCubit(
                        getIt.get<ServiceRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedServiceByCategoryIdCubit(
                        getIt.get<ServiceRepoImpl>())),
                /// Address Providers
                BlocProvider(
                    create: (context) =>
                        GetAllAddressCubit(getIt.get<AddressRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetAddressByIdCubit(getIt.get<AddressRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertAddressCubit(getIt.get<AddressRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertAddressForCurrentUserCubit(getIt.get<AddressRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        SetAddressMainCubit(getIt.get<AddressRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertAddressAndReturnIdForCurrentUserCubit(getIt.get<AddressRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateAddressCubit(getIt.get<AddressRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteAddressByIdCubit(
                        getIt.get<AddressRepoImpl>())),
                /*BlocProvider(
            create: (context) =>
                GetAddressCountCubit(getIt.get<ServiceRepoImpl>())),
        BlocProvider(
            create: (context) => GetAllPaginatedAddressCubit(
                getIt.get<ServiceRepoImpl>())),
        BlocProvider(
            create: (context) => GetAllPaginatedAddressByCategoryIdCubit(
                getIt.get<ServiceRepoImpl>())),*/
                BlocProvider(
                    create: (context) =>
                        InsertAddressAndReturnIdCubit(getIt.get<AddressRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetAllAddressByCurrentUserCubit(getIt.get<AddressRepoImpl>())),
                /// Packages Providers
                BlocProvider(
                    create: (context) =>
                        GetAllPackageCubit(getIt.get<PackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetPackageByIdCubit(getIt.get<PackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertPackageCubit(getIt.get<PackageRepoImpl>())),
                /// Custom Packages Providers
                BlocProvider(
                    create: (context) =>
                        GetAllCustomPackageCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCustomPackageCountCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetRejectedCustomPackageCountCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetAcceptedCustomPackageCountCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetPendingCustomPackageCountCubit(getIt.get<CustomPackageRepoImpl>())),
                /*BlocProvider(
            create: (context) =>
                GetAllPaginatedCustomPackageCubit(getIt.get<CustomPackageRepoImpl>())),*/
                BlocProvider(
                    create: (context) =>
                        GetAllPaginatedAcceptedCustomPackageCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetAllPaginatedPendingCustomPackageCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetAllPaginatedRejectedCustomPackageCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCustomPackageByIdCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertCustomPackageCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        RejectCustomPackageByIdCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        AcceptCustomPackageByIdCubit(getIt.get<CustomPackageRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertCustomPackageForCurrentUserCubit(getIt.get<CustomPackageRepoImpl>())),
                /*BlocProvider(
              create: (context) =>
                  InsertCustomPackageForCurrentUserCubit(getIt.get<CustomPackageRepoImpl>())),*/
                /// Region Providers
                BlocProvider(
                    create: (context) =>
                        GetAllRegionCubit(getIt.get<RegionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetRegionByIdCubit(getIt.get<RegionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetRegionByNameCubit(getIt.get<RegionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertRegionCubit(getIt.get<RegionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateRegionCubit(getIt.get<RegionRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteRegionByIdCubit(
                        getIt.get<RegionRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetRegionCountCubit(getIt.get<RegionRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedRegionCubit(
                        getIt.get<RegionRepoImpl>())),
                /// City Providers
                BlocProvider(
                    create: (context) =>
                        GetAllCityCubit(getIt.get<CityRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCityByIdCubit(getIt.get<CityRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertCityCubit(getIt.get<CityRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateCityCubit(getIt.get<CityRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteCityByIdCubit(
                        getIt.get<CityRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetCityCountCubit(getIt.get<CityRepoImpl>())),
                BlocProvider(
                    create: (context) => GetAllPaginatedCityCubit(
                        getIt.get<CityRepoImpl>())),
                BlocProvider(
                    create: (context) => GetCityByNameCubit(
                        getIt.get<CityRepoImpl>())),

                /// UserCoupon Providers
                BlocProvider(
                    create: (context) =>
                        GetAllUserCouponCubit(getIt.get<UserCouponRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetUserCouponByIdCubit(getIt.get<UserCouponRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertUserCouponCubit(getIt.get<UserCouponRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateUserCouponCubit(getIt.get<UserCouponRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteUserCouponByIdCubit(
                        getIt.get<UserCouponRepoImpl>())),
                /// OfferCoupon Providers
                BlocProvider(
                    create: (context) =>
                        GetAllOfferCouponCubit(getIt.get<CouponRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetOfferCouponByIdCubit(getIt.get<CouponRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        GetOfferCouponByCodeCubit(getIt.get<CouponRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertOfferCouponCubit(getIt.get<CouponRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateOfferCouponCubit(getIt.get<CouponRepoImpl>())),
                BlocProvider(
                    create: (context) => DeleteOfferCouponByIdCubit(
                        getIt.get<CouponRepoImpl>())),
                /// ShoppingCart Providers
                BlocProvider(
                    create: (context) =>
                        GetShoppingCartForCurrentUserCubit(getIt.get<ShoppingCartRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        DeleteShoppingCartByIdCubit(getIt.get<ShoppingCartRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        DeleteShoppingCartRangeCubit(getIt.get<ShoppingCartRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertShoppingCartForCurrentUserCubit(getIt.get<ShoppingCartRepoImpl>())),
                /// ShoppingCartItem Providers
                BlocProvider(
                    create: (context) =>
                        GetShoppingCartItemByIdCubit(getIt.get<ShoppingCartRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        DeleteShoppingCartItemByIdCubit(getIt.get<ShoppingCartRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        DeleteShoppingCartItemRangeCubit(getIt.get<ShoppingCartRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        InsertShoppingCartItemCubit(getIt.get<ShoppingCartRepoImpl>())),
                BlocProvider(
                    create: (context) =>
                        UpdateShoppingCartItemCubit(getIt.get<ShoppingCartRepoImpl>())),
                /*  BlocProvider(
            create: (context) =>
                GetPackageByIdCubit(getIt.get<PackageRepoImpl>())),
        BlocProvider(
            create: (context) =>
                InsertPackageCubit(getIt.get<PackageRepoImpl>())),*/
                /// Subscription Providers
                BlocProvider(
                    create: (context) => GetAllSubscriptionForCurrentUserCubit(getIt.get<SubscriptionRepoImpl>())),
                BlocProvider(
                    create: (context) => GetSubscriptionByIdCubit(getIt.get<SubscriptionRepoImpl>())),
                BlocProvider(
                    create: (context) => GetActiveSubscriptionCubit(getIt.get<SubscriptionRepoImpl>())),
                BlocProvider(
                    create: (context) =>  InsertSubscriptionForCurrentUserCubit(getIt.get<SubscriptionRepoImpl>())),
                BlocProvider(
                    create: (context) => InsertSubscriptionCubit(getIt.get<SubscriptionRepoImpl>())),
                BlocProvider(
                    create: (context) => GetCheckRemainingDeliveriesCubit(getIt.get<SubscriptionRepoImpl>())),
                BlocProvider(create:
                    (context) => GetCheckRemainingPiecesCubit(getIt.get<SubscriptionRepoImpl>())),
                BlocProvider(create:
                    (context) => GetSubscriptionByUserIdCubit(getIt.get<SubscriptionRepoImpl>())),
                /// Profile Providers
                BlocProvider(create:
                    (context) => GetProfileByIdCubit(getIt.get<ProfileRepoImpl>())),
                BlocProvider(create:
                    (context) => GetProfileForCurrentUserCubit(getIt.get<ProfileRepoImpl>())),

*/
              ],
              /*BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
         /// change theme
          // Trigger theme change (anywhere in UI)
          // context.read<ThemeCubit>().toggleTheme();
          /// للوصول للبيانات
          /*final services = context.read<ServiceCubit>().state.services;
final featured = context.read<ServiceCubit>().state.featuredServices;
final laundryProviders = context.read<ServiceCubit>().state.laundryProviders;*/
         /*BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, languageState) {
              return */
          return  MaterialApp(
                theme: themeState.currentTheme,
                darkTheme: themeState.darkTheme,
                themeMode: themeState.themeMode,
                debugShowCheckedModeBanner: false,
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,

                // supportedLocales: const [Locale('ar'), Locale('en')],
                home: const SplashScreen(),

                routes: {
                  '/home': (context) => HomeScreen(),
                  '/onboarding': (context) => const OnboardingScreen(),
                  '/cart': (context) => CartScreen(),
                  '/profile': (context) => const ProfileScreen(),
                  // '/service': (context) => ServiceDetailScreen(),
                  '/checkout': (context) => CheckoutScreen(),
                  '/tracking': (context) => TrackingScreen(),
                  '/register': (context) => RegisterScreen(),
                  '/login': (context) => LoginScreen(),
                  '/offer': (context) => OffersScreen(),
                  '/orders': (context) => OrdersScreen(),
                  '/wallet': (context) => WalletScreen(),
                  '/invoices': (context) => InvoicesScreen(),
                  '/favorites': (context) => FavoritesScreen(),
                  '/security': (context) => SecurityScreen(),
                  '/coupons': (context) => CouponsScreen(),
                  '/otp': (context) =>
                      OtpScreen(type: 'register', phone: '01062233218'),
                  '/provider-detail': (context) {
                    final args =
                        ModalRoute.of(context)?.settings.arguments;

                    if (args is LaundryProvider) {
                      return ProviderDetailScreen(provider: args);
                    }

                    return ProviderDetailScreen(
                      provider: LaundryProvider(
                        id: 1,
                        name: 'مغسلة تجريبية',
                        logo: 'assets/images/laundry1_logo.png',
                        cover: 'assets/images/laundry1_cover.jpg',
                        rating: 4.5,
                        reviews: 100,
                        distance: 2.0,
                        services: ['غسيل ملابس', 'كي الملابس'],
                        priceRange: '50-150 ريال',
                        deliveryTime: '30-60 دقيقة',
                        isOpen: true,
                        specialOffer: 'خصم 15% على أول طلب',
                      ),
                    );
                  },
                  '/map-selection': (context) => MapSelectionScreen(
                    initialAddress: "اختر موقع التوصيل".tr(),
                    onAddressSelected: (address) {},
                  ),
                },

                onUnknownRoute: (_) => MaterialPageRoute(
                  builder: (_) => Scaffold(
                    appBar: AppBar(title:  Text("صفحة غير موجودة".tr())),
                    body: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline,
                              size: 64, color: Colors.red),
                          const SizedBox(height: 20),
                           Text("الصفحة غير موجودة".tr()),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () => Navigator.pushReplacementNamed(
                                context, '/home'),
                            child:  Text("العودة للرئيسية".tr()),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          )*/
              // Trigger theme change (anywhere in UI)
              // context.read<ThemeCubit>().toggleTheme();
              /// للوصول للبيانات
              /*final services = context.read<ServiceCubit>().state.services;
final featured = context.read<ServiceCubit>().state.featuredServices;
final laundryProviders = context.read<ServiceCubit>().state.laundryProviders;*/
              /*BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, languageState) {
              return */

              child:  BlocBuilder<ThemeCubit, ThemeState>(
                  builder: (context, themeState) {
                    return BlocBuilder<LanguageCubit, LanguageState>(
                      builder: (context, languageState) {
                        // Update EasyLocalization dynamically if needed
                        if (context.locale != languageState.locale) {
                          context.setLocale(languageState.locale);
                        }
                        return MaterialApp(
                          title: Constants.appName,
                          debugShowCheckedModeBanner: false,
                          theme: themeState.lightTheme,
                          darkTheme: themeState.darkTheme,
                          themeMode: themeState.themeMode,
                          locale: context.locale, // Use EasyLocalization locale
                          supportedLocales: context.supportedLocales,
                          localizationsDelegates: context.localizationDelegates,
                          /*locale: languageState.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,*/
                          // const SplashScreen()
                          home:Constants.token == ""
                              ?  SplashScreen()
                              : LoginScreen(),
                          routes: {
                            '/home': (context) => HomeScreen(),
                            '/onboarding': (context) => const OnboardingScreen(),
                            '/cart': (context) => CartScreen(),
                            '/checkout': (context) => CheckoutScreen(),
                            // '/checkout': (context) => CheckoutScreen(),
                            '/profile': (context) => const ProfileScreen(),
                            // '/service': (context) => ServiceDetailScreen(),
                            // '/tracking': (context) => TrackingScreen(),
                            '/register': (context) => RegisterScreen(),
                            '/login': (context) => LoginScreen(),
                            '/offer': (context) => OffersScreen(),
                            '/orders': (context) => OrdersScreen(),
                            '/favorites': (context) => FavoritesScreen(),
                            // '/payment': (context) => PaymentMethodsScreen(),
                            /* '/wallet': (context) => WalletScreen(),
                  '/favorites': (context) => FavoritesScreen(),*/
                            // '/invoices': (context) => InvoicesScreen(),
                            // '/invoices': (context) => InvoicesScreen(),
                            '/security': (context) => SecurityScreen(),
                            '/coupons': (context) => CouponsScreen(),
                            '/package':(context) => PackageScreen(),
                            '/subscription':(context) => SubscriptionScreen(),
                            //    '/update-profile': (_) =>  UpdateProfileScreen(),
                            '/address':(context) => AddressScreen(),
                            '/otp': (context) => OtpScreen(type: 'register', phone: '01062233218'),
                            '/provider-detail': (context) {
                              final args = ModalRoute.of(context)?.settings.arguments;

                              if (args is BranchModel) {
                                return ProviderDetailScreen(provider: args);
                              }

                              /// ❌ بدل dummy data
                              return const Scaffold(
                                body: Center(
                                  child: Text("No Provider Data Found"),
                                ),
                              );
                            },
                            /*'/provider-detail': (context) {
                    final args =
                        ModalRoute
                            .of(context)
                            ?.settings
                            .arguments;
                        /*if (args is LaundryProviderModel) {
                      return ProviderDetailScreen(provider: args);
                    }
                    return ProviderDetailScreen(
                      provider: LaundryProviderModel(
                        id: 1,
                        name: 'مغسلة تجريبية',
                        logo: 'assets/images/laundry1_logo.png',
                        cover: 'assets/images/laundry1_cover.jpg',
                        rating: 4.5,
                        reviews: 100,
                        distance: 2.0,
                        services: ['غسيل ملابس', 'كي الملابس'],
                        priceRange: '50-150 ريال',
                        deliveryTime: '30-60 دقيقة',
                        isOpen: true,
                        specialOffer: 'خصم 15% على أول طلب',
                      ),
                    );*/
                    if (args is BranchModel) {
                      return ProviderDetailScreen(provider: args);
                    }
                    return ProviderDetailScreen(
                      provider: BranchModel(
                        id: 1,
                        name: 'مغسلة النخبة',
                        email: 'elite@laundry.com',
                        imageUrl: 'assets/icons/c1.png',
                        phoneNumber: '+966500000001',
                        laundryId: 1,
                        laundryName: 'شركة المغاسل الحديثة',
                        longitude: 46675300,
                        latitude: 24713600,
                        distanceKm: 2,
                        deliveryMinMinutes: 30,
                        deliveryMaxMinutes: 45,
                        approximateServiceTime: 24,
                        minPrice: 50,
                        maxPrice: 200,
                        avgRate: 5, // int only in your model

                        services: [
                          BranchServiceModel(
                            id: 1,
                            branchId: 1,
                            branchName: 'مغسلة النخبة',
                            serviceId: 1,
                            serviceName: 'غسيل ملابس',
                            price: 50,
                            urgentPrice: 80,
                            isActive: true,
                            isServiceAvailable: true,
                            serviceEstimatedTime: 24,
                            serviceUrgentEstimatedTime: 8,
                          ),
                          BranchServiceModel(
                            id: 2,
                            branchId: 1,
                            branchName: 'مغسلة النخبة',
                            serviceId: 2,
                            serviceName: 'كي الملابس',
                            price: 30,
                            urgentPrice: 50,
                            isActive: true,
                            isServiceAvailable: true,
                          ),
                        ],

                        ratings: [
                          RatingModel(
                            id: 1,
                            userId: 10,
                            user: 'أحمد',
                            branchId: 1,
                            branch: 'مغسلة النخبة',
                            rate: 5,
                            comment: 'خدمة ممتازة وسريعة',
                            commentedAt: DateTime.now().toIso8601String(),
                            status: 1,
                          ),
                        ],
                      ),
                    );
                  },*/
                            '/map-selection': (context) => MapSelectionScreen(
                              initialAddress: "اختر موقع التوصيل".tr(),
                              currentLatitude: '0.0',
                              currentLongitude: '0.0',
                            ),
                            /*'/map-selection': (context) =>
                      MapSelectionScreen(
                        initialAddress: "اختر موقع التوصيل".tr(),
                        onAddressSelected: (address) {

                        },
                      ),*/
                          },
                          onUnknownRoute: (_) =>
                              MaterialPageRoute(
                                builder: (_) =>
                                    Scaffold(
                                      appBar: AppBar(title: Text("صفحة غير موجودة".tr())),
                                      body: Center(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            const Icon(Icons.error_outline,
                                                size: 64, color: Colors.red),
                                            const SizedBox(height: 20),
                                            Text("الصفحة غير موجودة".tr()),
                                            const SizedBox(height: 20),
                                            ElevatedButton(
                                              onPressed: () =>
                                                  Navigator.pushReplacementNamed(
                                                      context, '/home'),
                                              child: Text("العودة للرئيسية".tr()),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                              ),
                        );
                      },
                    );
                  })
          );
        }
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مندوب توصيل المغسلة'.tr(),
      theme: getLightTheme(),
      darkTheme: getDarkTheme(),
      themeMode: appSettings.themeMode,
      locale: appSettings.locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (locale, supportedLocales) {
        // إذا لم يكن هناك locale محدد، استخدم اللغة العربية
        if (locale == null) {
          return const Locale('ar');
        }

        // تحقق من دعم اللغة
        for (var supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == locale.languageCode) {
            return supportedLocale;
          }
        }

        // إذا لم تكن اللغة مدعومة، استخدم اللغة العربية
        return const Locale('ar');
      },
      home: const LoginPage(),
      builder: (context, child) {
        // تحديث شريط الحالة بناءً على الوضع المظلم
        final isDark = Theme.of(context).brightness == Brightness.dark;
        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle(
            statusBarColor: isDark ? Colors.black : const Color(0xFF0274C6),
            statusBarIconBrightness: isDark ? Brightness.light : Brightness.light,
            systemNavigationBarColor: isDark ? Colors.black : Colors.white,
            systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          ),
        );

        // تعيين اتجاه النص بناءً على اللغة
        final textDirection = appSettings.isArabic ? TextDirection.rtl : TextDirection.ltr;

        return Directionality(
          textDirection: textDirection,
          child: child!,
        );
      },
    );
  }
}*/
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await CacheHelper.init();

  setupServiceLocator();

  DioHelper.init();

  final tokenRaw = CacheHelper.get(key: Constants.tokenKey);
  final token = tokenRaw is String ? tokenRaw : '';

  if (token.isNotEmpty) {
    // نخلي التوكن متاح في Constants برضه، عشان الشاشات اللي بتفحص
    // Constants.token (زي شاشة البداية) تشوف إن فيه مستخدم مسجل.
    Constants.token = token;
    DioHelper.setToken(token);
  }

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translation',
      fallbackLocale: const Locale('ar'),
      saveLocale: true,
      useOnlyLangCode: true,
      child: ChangeNotifierProvider(
        create: (_) => AppSettings(), // 👈 هنا الحل
        child: RestartWidget(child: const LaundryDeliveryApp()),
      ),
    ),
  );
}

class LaundryDeliveryApp extends StatelessWidget {
  const LaundryDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appSettings = Provider.of<AppSettings>(context);
    final locale = context.locale;
    DioHelper.dio.options.headers['lang'] = locale.languageCode;

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            /// Auth Providers
            BlocProvider(create: (_) => LoginCubit(getIt.get<AuthRepoImpl>())),
            BlocProvider(
              create: (_) => GenerateCodeCubit(getIt.get<AuthRepoImpl>()),
            ),
            BlocProvider(
              create: (_) => VerifyDeliveryCodeCubit(getIt.get<AuthRepoImpl>()),
            ),
            BlocProvider(
              create: (_) => UploadImageCubit(getIt.get<AuthRepoImpl>()),
            ),

            /// Delivery Process Providers
            BlocProvider(
              create:
                  (_) => DeleteDeliveryProcessByIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => GetAllDeliveredForDeliveryProcessCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => GetAllDeliveryProcessByCurrentUserCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => GetAllPaginatedDeliveryProcessCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) =>
                      GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit(
                        getIt.get<DeliveryProcessRepoImpl>(),
                      ),
            ),
            BlocProvider(
              create:
                  (_) => GetDeliveryProcessByIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => GetDeliveryProcessByOrderIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => GetDeliveryProcessCountCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => GetDeliveryProcessWithOrderDetailsByIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => InsertDeliveryProcessAndReturnIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => InsertDeliveryProcessCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => InsertDeliveryProcessAndReturnIdForCurrentUserCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => InsertDeliveryProcessForCurrentUserCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => GetDeliveryProcessByOrderIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => CancelDeliveryProcessByIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),

            BlocProvider(
              create:
                  (_) => GetAllOrderForRepresentiveForCurrentUserCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => UpdateDeliveryProcessCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),

            /// Address Provider
            BlocProvider(
              create: (_) => GetAddressByIdCubit(getIt.get<AddressRepoImpl>()),
            ),
            BlocProvider(
              create:
                  (_) => UploadOrderDeliveryImageCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => UploadOrderReceiptImageCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => InsertOrderDeliveryImageCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => InsertOrderDeliveryImageCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => InsertOrderReceiptImageCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),

            /// Representive Statics
            BlocProvider(
              create:
                  (_) => GetRepresentativeStaticsStaticsCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),

            ///  Branches
            BlocProvider(
              create:
                  (context) => GetBranchByIdCubit(getIt.get<BranchRepoImpl>()),
            ),
            BlocProvider(
              create:
                  (context) => InsertBranchCubit(getIt.get<BranchRepoImpl>()),
            ),
            BlocProvider(
              create:
                  (context) => UpdateBranchCubit(getIt.get<BranchRepoImpl>()),
            ),
            BlocProvider(
              create:
                  (context) =>
                      DeleteBranchByIdCubit(getIt.get<BranchRepoImpl>()),
            ),
            ////
            BlocProvider(
              create:
                  (_) => PickedDeliveryProcessFromClientByIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => PickupDeliveryProcessFromLaundryByIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => DeliveredDeliveryProcessToClientByIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (_) => DeliveredDeliveryProcessToLaundryByIdCubit(
                    getIt.get<DeliveryProcessRepoImpl>(),
                  ),
            ),

            ///  Order Providers
            BlocProvider(
              create: (context) => GetAllOrderCubit(getIt.get<OrderRepoImpl>()),
            ),
            BlocProvider(
              create:
                  (context) => GetOrderByIdCubit(getIt.get<OrderRepoImpl>()),
            ),
            BlocProvider(
              create: (context) => InsertOrderCubit(getIt.get<OrderRepoImpl>()),
            ),
            BlocProvider(
              create: (context) => UpdateOrderCubit(getIt.get<OrderRepoImpl>()),
            ),
            BlocProvider(
              create:
                  (context) => DeleteOrderByIdCubit(getIt.get<OrderRepoImpl>()),
            ),
            BlocProvider(
              create:
                  (context) => GetAllOrderForCurrentUserCubit(
                    getIt.get<OrderRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => GetAllOrderForCurrentUserCubit(
                    getIt.get<OrderRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => InsertOrderAndReturnIdForCurrentUserCubit(
                    getIt.get<OrderRepoImpl>(),
                  ),
            ),

            BlocProvider(
              create:
                  (context) => InsertOrderForCurrentUserCubit(
                    getIt.get<OrderRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => InsertOrderWithItemsForCurrentUserCubit(
                    getIt.get<OrderRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) =>
                      InsertOrderWithItemsAndReturnIdForCurrentUserCubit(
                        getIt.get<OrderRepoImpl>(),
                      ),
            ),

            /// OrderItem Providers
            BlocProvider(
              create:
                  (context) =>
                      GetAllOrderItemByOrderIdCubit(getIt.get<OrderRepoImpl>()),
            ),
            /*BlocProvider(
              create: (_) => PickupDeliveryProcessFromLaundryByIdCubit(getIt.get<DeliveryProcessRepoImpl>()),
            ),*/
            /// Branch Service Providers
            BlocProvider(
              create:
                  (context) => GetAllBranchServiceCubit(
                    getIt.get<BranchServiceRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => GetAllBranchServiceByServiceIdCubit(
                    getIt.get<BranchServiceRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => GetBranchServiceByIdCubit(
                    getIt.get<BranchServiceRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => InsertBranchServiceCubit(
                    getIt.get<BranchServiceRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => UpdateBranchServiceCubit(
                    getIt.get<BranchServiceRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => DeleteBranchServiceByIdCubit(
                    getIt.get<BranchServiceRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => GetBranchServiceCountCubit(
                    getIt.get<BranchServiceRepoImpl>(),
                  ),
            ),
            BlocProvider(
              create:
                  (context) => GetAllPaginatedBranchServiceCubit(
                    getIt.get<BranchServiceRepoImpl>(),
                  ),
            ),

            /// Tracking Provider
            BlocProvider(create: (_) => TrackingCubit()),

            /// Profile / Current User
            BlocProvider(
              create: (_) => GetCurrentUserCubit(getIt.get<ProfileRepoImpl>()),
            ),
            /*BlocProvider(
        create: (_) => InsertDeliveryProcessAndReturnIdForCurrentUserCubit(getIt.get<DeliveryProcessRepoImpl>()),
        )*/
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,

            /// 🌍 Localization (خليك consistent)
            locale: locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            localeResolutionCallback: (deviceLocale, supportedLocales) {
              if (deviceLocale == null) return locale;
              return supportedLocales.firstWhere(
                (supportedLocale) =>
                    supportedLocale.languageCode == locale.languageCode,
                orElse: () => locale,
              );
            },

            /// 🎨 Theme
            theme: getLightTheme(),
            darkTheme: getDarkTheme(),
            themeMode: appSettings.themeMode,

            /// 🏠 Start
            home: RestartWidget.home(const LoginPage()),
            /*/// 🔁 Routes
            routes: {
              '/home': (_) => HomePage(),
              '/login': (_) => LoginPage(),
              // '/orders': (_) => OrdersScreen(),
            },
*/
            /// ⚙️ System UI
            builder: (context, child) {
              final isDark = Theme.of(context).brightness == Brightness.dark;

              SystemChrome.setSystemUIOverlayStyle(
                SystemUiOverlayStyle(
                  statusBarColor:
                      isDark ? Colors.black : const Color(0xFF0274C6),
                  statusBarIconBrightness: Brightness.light,
                  systemNavigationBarColor:
                      isDark ? Colors.black : Colors.white,
                  systemNavigationBarIconBrightness:
                      isDark ? Brightness.light : Brightness.dark,
                ),
              );

              return Directionality(
                textDirection:
                    locale.languageCode == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                child: child!,
              );
            },
          ),
        );
      },
    );
  }
}
