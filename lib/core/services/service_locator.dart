/*import 'package:foodline/features/aio_point_sales/cashier/data/repos/store_repo/store_repo_impl.dart';
import 'package:foodline/features/aio_point_sales/cashier_request/data/repos/cashier_request_repo/cashier_order_repo_impl.dart';
import 'package:foodline/features/aio_point_sales/point_of_sales_settings/data/repos/config_pos_repo_impl.dart';
import '../../features/aio_point_sales/cashier/data/repos/cashier_session_repo/cashier_session-repo_impl.dart';
import '../../features/aio_point_sales/cashier/data/repos/payment_method_repo/payment_method_repo_impl.dart';
import '../../features/aio_point_sales/cashier_employees/data/repos/cashier_repo_impl.dart';
import '../../features/aio_point_sales/cashier_employees/data/repos/staff_repo_impl.dart';
import '../../features/aio_point_sales/cashier_machine/data/repos/cashier_machine_repo_impl.dart';
import '../../features/aio_point_sales/cashier_shift/data/repos/cashier_shift_repo_impl.dart';
import '../../features/aio_point_sales/work_shifts/data/repos/work_shift_repo_impl.dart';
import '../../features/aio_sales/sales/clients/data/repos/client_repo_impl.dart';
import '../../features/aio_sales/sales/invoices/data/repos/invoice_repo_impl.dart';
import '../../features/aio_sales/sales/items/data/repos/item_repo/item_repo_impl.dart';
import '../../features/aio_sales/sales/price_offers/data/repos/quotation_repo_impl.dart';
import '../../features/art_school/auth/data/repos/auth_repo_impl.dart';
import '../../features/purchase/purchase_invoice/data/repos/purhcase_invoice_repo_impl.dart';
import '../../features/purchase/purchase_order/data/repos/purchase_repo_impl.dart';
import '../../features/purchase/purchase_quotation/data/repos/purchase_quotation_repo_impl.dart';
import '../../features/purchase/purchase_returns/data/repos/purchase_returns_repo_impl.dart';
import '../../features/purchase/purchase_settings/data/repos/purchase_config_repo_impl.dart';
import '../../features/purchase/quotation_request/data/repos/quotation_request_repo_impl.dart';
import '../../features/purchase/request_receipt/data/repos/receipt_repo_impl.dart';
import '../../features/purchase/supplier/data/repos/supplier_repo_impl.dart';*/
/*getIt.registerSingleton<CinemaHistoryRepoImpl>(CinemaHistoryRepoImpl());
  getIt.registerSingleton<ExamRepoImpl>(ExamRepoImpl());
  getIt.registerSingleton<StudentExamAnswerRepoImpl>(StudentExamAnswerRepoImpl());
  getIt.registerSingleton<HomeWorkRepoImpl>(HomeWorkRepoImpl());
  getIt.registerSingleton<StudentHomeWorkAnswerRepoImpl>(StudentHomeWorkAnswerRepoImpl());
  getIt.registerSingleton<CourseNoteRepoImpl>(CourseNoteRepoImpl());
  getIt.registerSingleton<CourseRequirementRepoImpl>(CourseRequirementRepoImpl());
  getIt.registerSingleton<CourseTimeLineRepoImpl>(CourseTimeLineRepoImpl());
  getIt.registerSingleton<CourseContentRepoImpl>(CourseContentRepoImpl());
  getIt.registerSingleton<ChattingRepoImpl>(ChattingRepoImpl());
  getIt.registerSingleton<StudentExamPaymentRepoImpl>(StudentExamPaymentRepoImpl());
  getIt.registerSingleton<ApplicationCourseRepoImpl>(ApplicationCourseRepoImpl());
  getIt.registerSingleton<PostRepoImpl>(PostRepoImpl());*/
import 'package:app/features/branch/data/repos/branch_repos/branch_repo_impl.dart';
import 'package:get_it/get_it.dart';

import '../../features/address/data/address_repo/address_repo_impl.dart';
import '../../features/auth/data/repos/auth_repo_impl.dart';
import '../../features/branch_service/data/repos/branch_service_repos/branch_service_repo_impl.dart';
import '../../features/delivery_process/data/delivery_process_repo/delivery_process_repo_impl.dart';
import '../../features/order/data/repos/order_repo_impl.dart';
import '../../features/profile/data/profile_repo/profile_repo_impl.dart';

final getIt = GetIt.instance;
Future<void> setupServiceLocator() async{
  getIt.registerSingleton<AuthRepoImpl>(AuthRepoImpl());
  getIt.registerSingleton<DeliveryProcessRepoImpl>(DeliveryProcessRepoImpl());
  getIt.registerSingleton<AddressRepoImpl>(AddressRepoImpl());
  getIt.registerSingleton<BranchServiceRepoImpl>(BranchServiceRepoImpl());
  getIt.registerSingleton<BranchRepoImpl>(BranchRepoImpl());
  getIt.registerSingleton<OrderRepoImpl>(OrderRepoImpl());
  getIt.registerSingleton<ProfileRepoImpl>(ProfileRepoImpl());
  /*getIt.registerSingleton<CategoryRepoImpl>(CategoryRepoImpl());
  getIt.registerSingleton<BranchServiceRepoImpl>(BranchServiceRepoImpl());
  getIt.registerSingleton<BranchRepoImpl>(BranchRepoImpl());
  getIt.registerSingleton<ServiceRepoImpl>(ServiceRepoImpl());
  getIt.registerSingleton<CompanyRepoImpl>(CompanyRepoImpl());
  getIt.registerSingleton<AuthRepoImpl>(AuthRepoImpl());
  getIt.registerSingleton<AddressRepoImpl>(AddressRepoImpl());
  getIt.registerSingleton<PackageRepoImpl>(PackageRepoImpl());
  getIt.registerSingleton<SubscriptionRepoImpl>(SubscriptionRepoImpl());
  getIt.registerSingleton<OrderRepoImpl>(OrderRepoImpl());
  getIt.registerSingleton<ProfileRepoImpl>(ProfileRepoImpl());
  getIt.registerSingleton<ShoppingCartRepoImpl>(ShoppingCartRepoImpl());
  getIt.registerSingleton<MostOrderedRepoImpl>(MostOrderedRepoImpl());
  getIt.registerSingleton<LaundryRepoImpl>(LaundryRepoImpl());
  getIt.registerSingleton<FavouriteRepoImpl>(FavouriteRepoImpl());
  getIt.registerSingleton<RatingRepoImpl>(RatingRepoImpl());
  getIt.registerSingleton<RegionRepoImpl>(RegionRepoImpl());
  getIt.registerSingleton<CityRepoImpl>(CityRepoImpl());
  getIt.registerSingleton<UserCouponRepoImpl>(UserCouponRepoImpl());
  getIt.registerSingleton<PieceTypeRepoImpl>(PieceTypeRepoImpl());
  getIt.registerSingleton<BannerRepoImpl>(BannerRepoImpl());
  getIt.registerSingleton<CategoryBannerRepoImpl>(CategoryBannerRepoImpl());
  getIt.registerSingleton<CouponRepoImpl>(CouponRepoImpl());
  getIt.registerSingleton<CustomPackageRepoImpl>(CustomPackageRepoImpl());
  getIt.registerSingleton<MainSectionRepoImpl>(MainSectionRepoImpl());*/


  //
}