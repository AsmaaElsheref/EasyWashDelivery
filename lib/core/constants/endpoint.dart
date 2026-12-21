import '../config/app_environment.dart';

abstract class EndPoints {
  static const testBaseUrl = AppEnvironmentConfig.testApiBaseUrl;
  static const productionBaseUrl = AppEnvironmentConfig.productionApiBaseUrl;
  static String get loginImageApiBaseUrl => baseUrl;

  /// Selected automatically from the Android/iOS Flutter flavor.
  static String get baseUrl => AppEnvironmentConfig.apiBaseUrl;

  /// Uploaded files must always belong to the same host as [baseUrl].
  static String get fileBaseUrl => fileBaseUrlFor(baseUrl);

  static String fileBaseUrlFor(String apiBaseUrl) {
    return Uri.parse(
      apiBaseUrl,
    ).replace(path: '/', query: null, fragment: null).toString();
  }

  static String resolveFileUrl(String filePath, {String? apiBaseUrl}) {
    final selectedApiBaseUrl = apiBaseUrl ?? baseUrl;
    final value = filePath.trim();
    final parsed = Uri.tryParse(value);
    if (parsed != null && parsed.hasScheme && parsed.host.isNotEmpty) {
      return Uri.parse(fileBaseUrlFor(selectedApiBaseUrl))
          .replace(
            path: parsed.path,
            query: parsed.hasQuery ? parsed.query : null,
            fragment: parsed.hasFragment ? parsed.fragment : null,
          )
          .toString();
    }

    final relativePath = value.startsWith('/') ? value.substring(1) : value;
    return Uri.parse(
      fileBaseUrlFor(selectedApiBaseUrl),
    ).resolve(relativePath).toString();
  }

  static String resolveLoginImageUrl(String filePath) {
    return resolveFileUrl(filePath, apiBaseUrl: loginImageApiBaseUrl);
  }

  /// الإشعارات (مركز الإشعارات المحفوظ في الباك اند)
  static const notificationsForCurrentUser =
      'Notification/GetAllPaginatedForCurrentUser';
  static const notificationsCountForCurrentUser =
      'Notification/GetCountForCurrentUser';
  static const notificationsUnreadCount =
      'Notification/GetUnreadCountForCurrentUser';
  static const notificationMarkAsRead = 'Notification/MarkAsRead/';
  static const notificationMarkAllAsRead =
      'Notification/MarkAllAsReadForCurrentUser';

  /*// static const baseUrlOriginal ='http://92.205.130.158:5051/api/';
  static const baseUrl ='http://92.205.130.158:5051/api/';
  // static const baseUrl ='http://92.205.130.158:5051/api/';
  // static const fileBaseUrl ='http://92.205.130.158:5051/api/';
  static const fileBaseUrl ='http://92[.205.130.158:5051/';*/
  /// DeliveryProcess EndPoints
  // Order/GetOrdersForRepresentative
  static const getDeliveryProcessById = 'DeliveryProcess/GetById/';  static const getDeliveryProcessWithOrderDetails =
      'DeliveryProcess/GetWithOrderDetails/';

  /// Upload Images
  static String get uploadLoginImage => '${loginImageApiBaseUrl}Login/UploadImage';
  static const uploadOrderDeliveryImage = 'OrderDeliveryImage/UploadImage';
  static const uploadOrderReceiptImage = 'OrderReceiptImage/UploadImage';
  static const getAllDeliveredForDeliveryProcess =
      'DeliveryProcess/GetAllDelivered';
  static const getAllDeliveryProcess = 'DeliveryProcess/GetAll';
  static const getAllDeliveryProcessForCurrentUser =
      'DeliveryProcess/GetAllForCurrentUser';
  static const getAllRunningDeliveryForDeliveryProcess =
      'DeliveryProcess/GetAllRunningDeliveries';
  static const getDeliveryProcessCount =
      'DeliveryProcess/GetCount?'; // filter=s
  static const getAllPaginatedDeliveryProcess =
      'DeliveryProcess/GetAllPaginated?'; // pageSize=1&pageNumber=2&filter=s
  static const insertDeliveryProcess = 'DeliveryProcess/Insert';
  static const insertOrderDeliveryImage = 'OrderDeliveryImage/Insert';
  static const insertOrderReceiptImage = 'OrderReceiptImage/Insert';
  static const getDeliveryProcessByOrderId = 'DeliveryProcess/GetByOrder/';
  static const insertDeliveryProcessAndReturnId =
      'DeliveryProcess/InsertAndReturnId';
  static const insertDeliveryProcessForCurrentUser =
      'DeliveryProcess/InsertForCurrentUser';
  static const cancelDeliveryProcess = 'DeliveryProcess/Cancel/';
  static const insertDeliveryProcessAndReturnIdForCurrentUser =
      'DeliveryProcess/InsertForCurrentUserAndReturnId';
  static const rewardRepresentativeForDeliveryProcess =
      'DeliveryProcess/RewardRepresentative/';
  static const updateDeliveryProcess = 'DeliveryProcess/Update';
  static const deliveredDeliveryProcessToLaundry =
      'DeliveryProcess/DeliveredToLaundry/';
  static const deliveredDeliveryProcessToClient =
      'DeliveryProcess/DeliveredToClient/';
  static const pickedDeliveryProcessFromClient =
      'DeliveryProcess/PickedFromClient/';
  static const pickedDeliveryProcessFromLaundry =
      'DeliveryProcess/PickedFromLaundry/';
  static const deleteRangeForDeliveryProcess = 'DeliveryProcess/DeleteRange';
  static const deleteDeliveryProcess = 'DeliveryProcess/Delete/';

  ///  Representative Statics
  static const deliveryRepresentativeStatics =
      'DeliveryRepresentative/GetRepresentativeStatics';

  /// Profile / Current User
  static const getCurrentUser = 'DeliveryRepresentative/GetCurrentUser';
  /*static const setAddressMain = 'Address/SetAddressMain/';
  static const getAllDeliveryProcessByCurrentUser ='Address/GetAllByCurrentUser';
  static const insertDeliveryProcessAndReturnId ='Address/InsertAndReturnId';*/
  /*static const updateDeliveryProcess = 'Address/Update';
  static const deleteDeliveryProcess = 'Address/Delete/';*/
  /*//  static const baseUrl ='http://ahmedabdelalim-002-site54.stempurl.com/api/';
  // http://92.205.130.158:5050/
  // static const fileBaseUrl ='http://ahmedabdelalim-002-site54.stempurl.com/';
  /// Easy Washing EndPoints
  //  static const artSchoolBaseUrl ='http://ahmedabdelalim-002-site54.stempurl.com/api/';
  /*static const easyWashingSignUp = 'account/SaveStudent';
  static const loginEndPoint='account/login';
  static const forgotPassword = 'account/ForgetPassword';*/
*/
  /* // static const baseUrl ='http://apis.aio.systems/api/';
  static const registerEndPoint = 'account/register';
//  static const registerUrl= 'account/register';
  static const imageBaseUrl ='http://ahmedabdelalim-002-site44.ptempurl.com/';
  static const videoBaseUrl ='http://ahmedabdelalim-002-site44.ptempurl.com/';
  static const imageConcatinate="/Resources/ProfilesImages/";
  static const campingUploadFile='Resources/Camping/';
  static const getCities='Cities/GetAllByCountryId/';
  static const loginEndPoint='account/login';
  /// Quotation EndPoints
  static const getAllQuotation="Quotation/GetAll";
  static const insertQuotation="Quotation/Insert";
  static const getQuotationById="Quotation/GetById/";
  static const deleteQuotationById="Quotation/Delete/";
  static const deleteQuotationList='Quotation/DeleteList';
  /// Clients EndPoints
  static const getAllClientsByCompanyId="Client/GetAll/";
  static const insertClient="Client/Insert/";
  static const getClientById="Client/GetById/";
  static const updateClient="Client/Update";
  static const deleteClient='Client/Delete/';
  static const deleteClientsList='Client/DeleteList';
  /// Items EndPoints
  static const getAllItemsByCompanyId="Item/GetAll/";
  static const insertItem="Item/Insert/";
  static const getItemById ="Item/GetById/";
  static const updateItem ="Item/Update";
  static const deleteItem= "Item/Delete/";
//  static const deleteQuotationById="Quotation/Delete/";
  /// Coding units
  static const getAllCodingUnitsByCompanyId="CodingUnits/GetAll/";
  static const getCodingUnitById ="CodingUnits/GetById/";
   /// Countries EndPoints
  static const getAllCountries='Country/GetAll/';
  static const getCountryById='Country/GetById/';
 // static const getCountryById='Country/GetById/';
  /// Cashier EndPoints
  static const getAllCashier='Cashier/GetAll';
  static const getCashierById='Cashier/GetById/';
  static const insertCashier='Cashier/Insert';
  static const updateCashier='Cashier/Update';
  static const deleteCashier='Cashier/Delete/';
  ///  Branches EndPoints
  static const getAllBranches='Branch/GetAll/';
  static const getBranchById='Branch/GetById/';
  ///  Staff EndPoints
  static const getAllStaff='Staff/GetAll/';
  static const getStaffById='Staff/GetById/';
  static const insertStaff='Staff/Insert/';
  static const updateStaff='Staff/Update';
  static const deleteStaff='Staff/Delete/';
 /* static const postComment='Experience/Comment';
  static const EvaluationCampInsert='EvaluationCamp/Insert';
  static const getExperienceDetailsById='Experience/GetById/';
  static const GetAllEvaluationCampByCampId='EvaluationCamp/GetAllByCampIdId/';*/
  ///  Cashier Orders EndPoints
  static const getAllCashierOrders='CashierOrder/GetAll';
  static const getCashierOrderById='CashierOrder/GetById/';
  static const insertCashierOrder='CashierOrder/Insert';
  static const updateCashierOrder='CashierOrder/Update';
  static const deleteCashierOrder='CashierOrder/Delete/';
  /// Cashier Session EndPoints
  static const insertCashierSessionsWithOrders='CashierSession/InsertWithOrders';
  static const getCashierSessionsWithOrderById='CashierSession/GetByIdWithOrders/';
  static const insertCashierOrderWithItems='CashierOrder/InsertWithItems';
  static const updateCashierSession='CashierSession/Update';
  ///  Product EndPoints
  static const getAllStore='StoreItems/GetAll';
  static const insertAndReturnId ="StoreItems/InsertAndReturnId";
  ///  PaymentMethod EndPoints
  static const getAllPaymentMethods= 'PaymentMethod/GetAll';
  static const getPaymentMethodById='PaymentMethod/GetById/';
  /// Purchase Order EndPoints
  static const getAllPurchaseOrder='PurchaseOrder/GetAll';
  static const getPurchaseOrderById='PurchaseOrder/GetById/';
  static const getPurchaseOrderWithItemsById='PurchaseOrder/GetByIdWithItems/';
  static const insertPurchaseOrder='PurchaseOrder/Insert';
  static const updatePurchaseOrder='PurchaseOrder/Update';
  static const updatePurchaseOrderWithItems='PurchaseOrder/UpdateWithItems';
  static const deletePurchaseOrder='PurchaseOrder/Delete/';
  static const insertPurchaseOrderWithItems='PurchaseOrder/InsertWithItems';
  static const getAllPurchaseOrderWithItems='PurchaseOrder/GetAllWithItems';
  /// Purchase Invoice EndPoints
  static const getAllPurchaseInvoice='PurchaseInvoice/GetAll';
  static const getPurchaseInvoiceById='PurchaseInvoice/GetById/';
  static const getPurchaseInvoiceWithItemsById='PurchaseInvoice/GetByIdWithItems/';
  static const insertPurchaseInvoice='PurchaseInvoice/Insert';
  static const updatePurchaseInvoice='PurchaseInvoice/Update';
  static const updatePurchaseInvoiceWithItems='PurchaseInvoice/UpdateWithItems';
  static const deletePurchaseInvoice='PurchaseInvoice/Delete/';
  static const insertPurchaseInvoiceWithItems='PurchaseInvoice/InsertWithItems';
  static const getAllPurchaseInvoiceWithItems='PurchaseInvoice/GetAllWithItems';
  static const getAllNotPayedPurchaseInvoice='PurchaseInvoice/GetAllNotPayed';
  static const uploadFilePurchaseInvoice = 'PurchaseInvoice/UploadFile';
  /// Purchase Return EndPoints
  static const getAllReturnPurchase='ReturnPurchase/GetAll';
  static const getAllReturnPurchaseWithItems='ReturnPurchase/GetAllWithItems';
  static const getReturnPurchaseById='ReturnPurchase/GetById/';
  static const getReturnPurchaseWithItemsById='ReturnPurchase/GetByIdWithItems/';
  static const insertReturnPurchase='ReturnPurchase/Insert';
  static const insertReturnPurchaseWithItems='ReturnPurchase/InsertWithItems';
  static const updateReturnPurchase='ReturnPurchase/Update';
  static const updateReturnPurchaseWithItems='ReturnPurchase/UpdateWithItems';
  static const deleteReturnPurchase='ReturnPurchase/Delete/';
  /// Quotation Request EndPoints
  static const getAllQuotationRequest='QuotationRequest/GetAll';
  static const getAllQuotationRequestWithItems='QuotationRequest/GetAllWithItems';
  static const getQuotationRequestById='QuotationRequest/GetById/';
  static const getQuotationRequestWithItemsById='QuotationRequest/GetByIdWithItems/';
  static const insertQuotationRequest='QuotationRequest/Insert';
  static const insertQuotationRequestWithItems='QuotationRequest/InsertWithItems';
  static const updateQuotationRequest='QuotationRequest/Update';
  static const updateQuotationRequestWithItems='QuotationRequest/UpdateWithItems';
  static const deleteQuotationRequest='QuotationRequest/Delete/';
  ///  Purchase Quotation  EndPoints
  static const getAllPurchaseQuotation='PurchaseQuotation/GetAll';
  static const getAllPurchaseQuotationWithItems='PurchaseQuotation/GetAllWithItems';
  static const getPurchaseQuotationById='PurchaseQuotation/GetById/';
  static const getPurchaseQuotationWithItemsById='PurchaseQuotation/GetByIdWithItems/';
  static const insertPurchaseQuotation='PurchaseQuotation/Insert';
  static const insertPurchaseQuotationWithItems='PurchaseQuotation/InsertWithItems';
  static const updatePurchaseQuotation='PurchaseQuotation/Update';
  static const updatePurchaseQuotationWithItems='PurchaseQuotation/UpdateWithItems';
  static const deletePurchaseQuotation='PurchaseQuotation/Delete/';
  /// Request  Receipt EndPoints
  static const getAllRequestReceipt='RequestReceipt/GetAll';
  static const getRequestReceiptById='RequestReceipt/GetById/';
  static const getRequestReceiptWithItemsById='RequestReceipt/GetByIdWithItems/';
  static const insertRequestReceipt='RequestReceipt/Insert';
  static const updateRequestReceipt='RequestReceipt/Update';
  static const updateRequestReceiptWithItems='RequestReceipt/UpdateWithItems';
  static const deleteRequestReceipt='RequestReceipt/Delete/';
  static const insertRequestReceiptWithItems='RequestReceipt/InsertWithItems';
  static const getAllRequestReceiptWithItems='RequestReceipt/GetAllWithItems';*/
  /*  static const getCashierById='Cashier/GetById/';
  static const insertCashier='Cashier/Insert';
  static const updateCashier='Cashier/Update';
  static const deleteCashier='Cashier/Delete/';
  static const getAllAdventures='Adventure/GetAll';
  static const getAdventureByID='Adventure/GetById/';
  static const getAllAdventureEvaluationById='EvaluationAdventures/GetAllByAdventureIdId/';
  static const postAdventureEvaluation="EvaluationAdventures/Insert";
  /// EventWorld EndPoints
  static const getAllEventsWorld='EventWorld/GetAll';
  static const getEventsWorldByID='EventWorld/GetById/';
  /// Restaurant EndPoints
  static const getAllFood='Foods/GetAll';
  static const getFoodByID='Foods/GetById/';
  static const postFoodEvaluation ="EvaluationFoods/Insert";
  static const getAllFoodEvaluationsByFoodId="EvaluationFoods/GetAllByFoodIdId/";
  /// Souvenires EndPoints
  static const getAllSouvenires='Souvenirs/GetAll';
  static const getSouvenireById='Souvenirs/GetById/';
  static const postSouvenireEvaluation='EvaluationSouvenirs/Insert';
  static const getAllSouvenirEvaluations="EvaluationSouvenirs/GetAllBySouvenirId/";
  /// Visa InformationEndPoints
  static const getAllVisaInformation='Visa/GetAll';
  static const getVisaInformationById='Visa/GetById/';
  /// Experience EndPoints
   // Experience/Insert
  static const getAllExperience="Experience/GetAll";
  static const getExperienceById="Experience/GetById/";
  static const getMyExperiences='Experience/GetMyExperiences';
  static const postExperienceComment='Experience/Comment';
  static const insertExperience='Experience/Insert';
  static const postExperienceEvaluation="/EvaluationExperiens/Insert";
  static const getAllExperienceEvaluationById='EvaluationExperiens/GetAllByExperienceId/';
  /// EventWorlds EndPoints
  static const postEvaluationEventByEventId="Evaluation/Insert";
  static const getAllCampEvaluationByCampId="EvaluationCamp/GetAllByCampIdId";
  static const getAllEventEvaluations="Evaluation/GetAllByEventId/";
   /// Camping Groups EndPoints
  static const insertCampingGroupEndPoint="CampingGrope/Insert";
  static const getAllCampingGroup="CampingGrope/GetAll";
  static const getAllByCampingId="CampingGrope/GetAllByCampingId/";
  static const getCampingGroupByID="CampingGrope/GetById/";
  static const getCampingGroupForUser="CampingGrope/GetCampingGroupForUser/";
  /// Camping Group Request EndPoints
  static const insertCampingGroupRequest="CampingGroupRequests/Insert";
  static const getAllCampingGroupRequests="CampingGroupRequests/GetAll";
  static const getCampingGroupRequestById="CampingGroupRequests/GetById/";
  static const updateCampingGroupRequests="CampingGroupRequests/Update";

  /* static const getAllCampEvaluationByCampId="EvaluationCamp/GetAllByCampIdId";
  static const getAllEventEvaluations="Evaluation/GetAllByEventId/"; */
   /// chatting EndPoints
  static const sendChatMessage="ChatGroup/SendMessage";
  static const deleteChatGroup ='ChatGroup/DeleteGroup/';
  static const getAllMessagesByCampingGroupId ='ChatGroup/GetAllByCampingGroupId/';
  ///  CategoryFilter
  static const getCategoryFilterGetCount='CategoryFilter/GetCount/';
  static const getFilteredCategory='CategoryFilter/GetFiltered/'; */
  /// Auth EndPoints
  // static const getCurrentUserData = 'Account/GetCurrentUserData';
  static const verifyDeliveryCodeEndPoint = 'account/VerifyDeliveryCode';
  static const deleteAccount = 'account/DeleteAccount';
  static const generateCodeEndPoint = 'account/GenerateCode';
  static const registerEndPoint = 'User/InsertWithoutUser';
  static const loginEndPoint = 'account/login';

  /// Chat & Support EndPoints (الشات والدعم الفني)
  static const getChatConversations = 'Conversation/GetAllPaginated';
  static const getChatConversationsCount = 'Conversation/GetCount';
  static const getChatConversationById = 'Conversation/GetForCurrentUser/';
  static const getChatConversationByTicket =
      'Conversation/GetByTicketForCurrentUser/';
  static const getOrCreateCustomerConversation =
      'Conversation/GetOrCreateForOrder/';
  static const getOrCreateLaundryConversation =
      'Conversation/GetOrCreateForOrderLaundry/';
  static const getChatMessagesByConversation =
      'Message/GetByConversationForCurrentUser/';
  static const sendChatRoomMessage = 'Message/Send';
  static const uploadChatAttachment = 'MessageAttachment/UploadFile';
  static const getPresetMessages = 'PresetMessage/GetByType';
  static const getSupportTickets = 'SupportTicket/GetAllPaginatedForCurrentUser';
  static const getSupportTicketsCount = 'SupportTicket/GetCountForCurrentUser';
  static const getSupportTicketById = 'SupportTicket/GetForCurrentUser/';
  static const insertSupportTicket = 'SupportTicket/InsertAndReturnId';
  static const closeSupportTicket = 'SupportTicket/Close/';
  static const getChatUnreadCount = 'Conversation/GetUnreadCountForCurrentUser';
  static const markChatConversationRead = 'Conversation/MarkAsRead/';

  /// طلبات المنتجات (دورة توصيل المنتجات للمندوب)
  static const getProductOrdersAvailableForDelivery =
      'ProductOrder/GetAvailableForDelivery';
  static const getProductOrdersAssignedForCurrentUser =
      'ProductOrder/GetAssignedForCurrentUser';
  static const getProductOrdersHistory = 'ProductOrder/GetHistoryForCurrentUser';
  static const acceptProductOrder = 'ProductOrder/Accept/';
  static const deliverProductOrder = 'ProductOrder/Deliver/';

  /// Countries EndPoints
  static const getAllCountries = 'Country/GetAll';
  static const getCountryById = 'Country/GetById?Id=';

  ///  Categories EndPoints
  static const getAllCategories = 'Category/GetAll';
  static const getCategoryById = 'Category/GetById/';
  static const insertCategory = 'Category/Insert';
  static const updateCategory = 'Category/Update';
  static const deleteCategory = 'Category/Delete/';
  static const getCategoryCount = 'Category/GetCount';
  static const getAllPaginatedCategories = 'Category/GetAllPaginated?';

  ///  Banner EndPoints
  static const getActiveBanner = 'Banner/GetActiveBanners';
  static const getBannerById = 'Banner/GetById/';
  static const insertBanner = 'Banner/Insert';
  static const updateBanner = 'Banner/Update/';
  static const deleteBanner = 'Banner/Delete/';
  static const getBannerCount = 'Banner/GetCount?';
  static const getAllPaginatedBanners = 'Banner/GetAllPaginated?';
  static const getBannersByCategory = 'Banner/GetBannersByCategory/';

  ///  CategoriesBanner EndPoints
  static const getActiveCategoryBanner = 'CategoryBanner/GetActiveBanners';
  static const getCategoryBannerById = 'CategoryBanner/GetById/';
  static const insertCategoryBanner = 'CategoryBanner/Insert';
  static const updateCategoryBanner = 'CategoryBanner/Update/';
  static const deleteCategoryBanner = 'CategoryBanner/Delete/';
  static const getCategoryBannerCount = 'CategoryBanner/GetCount?filter=';
  static const getAllPaginatedCategoryBanners =
      'CategoryBanner/GetAllPaginated?';

  ///  Branch EndPoints
  static const getAllBranch = 'Branch/GetAll';
  static const getAllBranchByServiceId = 'Branch/GetAllByService/';
  static const getBranchById =
      'Branch/GetByIdForMobile/'; // GetByIdForMobile // GetById
  static const getLaundryByBranchId = 'Branch/GetByLaundary/';
  static const insertBranch = 'Branch/Insert';
  static const updateBranch = 'Branch/Update';
  static const deleteBranch = 'Branch/Delete/';

  static const getBranchCount = 'Branch/GetCount?filter=';
  static const getBranchCountByLocation = 'Branch/GetCountByLocation?';
  static const getAllPaginatedBranch = 'Branch/GetAllPaginated?';
  static const getAllPaginatedBranchByLocation =
      'Branch/GetAllPaginatedByLocation?';

  ///  ShoppingCart EndPoints
  static const getShoppingCartForCurrentUser = 'ShoppingCart/GetForCurrentUser';
  static const insertShoppingCart = 'ShoppingCart/Insert';
  static const insertShoppingCartForCurrentUser =
      'ShoppingCart/InsertForCurrentUser';
  static const updateShoppingCart = 'ShoppingCart/Update';
  static const deleteShoppingCart = 'ShoppingCart/Delete/';
  static const deleteShoppingCartRange = 'ShoppingCart/DeleteRange';

  ///  ShoppingCartItem EndPoints
  static const insertShoppingCartItem = 'ShoppingCartItem/Insert';
  static const updateShoppingCartItem = 'ShoppingCartItem/Update';
  static const getShoppingCartItemById = 'ShoppingCartItem/GetById/';
  static const deleteShoppingCartItem = 'ShoppingCartItem/Delete/';
  static const deleteShoppingCartItemRange = 'ShoppingCartItem/DeleteRange';
  /* static const getBranchCount ='Branch/GetCount';
  static const getAllPaginatedBranch ='Branch/GetAllPaginated?';*/
  ///  Order EndPoints
  static const getAllOrder = 'Order/GetAll';
  static const getOrdersForRepresentative = 'Order/GetOrdersForRepresentative';
  static const insertOrderWithItemsForCurrentUserAndReturnId =
      'Order/InsertWithItemsForCurrentUserAndReturnId';
  static const insertOrderWithItemsForCurrentUser =
      'Order/InsertWithItemsForCurrentUser';
  static const getAllOrderForCurrentUser = 'Order/GetAllForCurrentUser';
  static const getAllOrderByUserId = 'Order/GetAllByUser/';
  static const getOrderById = 'Order/GetById/';
  static const insertOrder = 'Order/Insert';
  static const insertOrderForCurrentUser = 'Order/InsertForCurrentUser';
  static const insertOrderAndReturnIdForCurrentUser =
      'Order/InsertForCurrentUserAndReturnId';
  static const updateOrder = 'Order/Update';
  static const deleteOrder = 'Order/Delete/';

  ///  OrderItem EndPoints
  static const getAllOrderItemByOrderId = 'OrderItem/GetAllByOrder/';
  static const insertOrderItem = 'OrderItem/Insert';
  static const updateOrderItem = 'OrderItem/Update';
  static const getOrderItemById = 'OrderItem/GetById/';
  static const deleteOrderItem = 'OrderItem/Delete/';
  static const deleteOrderItemRange = 'OrderItem/DeleteRange';

  ///  Addresses EndPoints
  static const getAllAddress = 'Address/GetAll';
  static const insertAddress = 'Address/Insert';
  static const insertAddressForCurrentUser = 'Address/InsertForCurrentUser';
  static const insertAddressAndReturnIdForCurrentUser =
      'Address/InsertForCurrentUserAndReturnId';
  static const setAddressMain = 'Address/SetAddressMain/';
  static const getAllAddressByCurrentUser = 'Address/GetAllByCurrentUser';
  static const insertAddressAndReturnId = 'Address/InsertAndReturnId';
  static const getAddressById = 'Address/GetById/';
  static const updateAddress = 'Address/Update';
  static const deleteAddress = 'Address/Delete/';

  ///  FavouriteLaundry EndPoints
  static const getAllFavouriteLaundry = 'FavouriteLaundry/GetAll/';
  static const getFavouriteLaundryById = 'FavouriteLaundry/GetById/';
  static const getAllFavouriteLaundryForCurrentUser =
      'FavouriteLaundry/GetAllForCurrentUser/';
  static const insertFavouriteLaundry = 'FavouriteLaundry/Insert';
  static const insertFavouriteLaundryForCurrentUser =
      'FavouriteLaundry/InsertForCurrentUser';
  static const updateFavouriteLaundry = 'FavouriteLaundry/Update';
  static const deleteFavouriteLaundry = 'FavouriteLaundry/Delete/';
  static const deleteFavouriteLaundryRange = 'FavouriteLaundry/DeleteRange';

  ///  FavouritePiece EndPoints
  static const getAllFavouritePiece = 'FavouritePiece/GetAll';
  static const getFavouritePieceById = 'FavouritePiece/GetById/';
  static const getAllFavouritePieceForCurrentUser =
      'FavouritePiece/GetAllForCurrentUser';
  static const insertFavouritePiece = 'FavouritePiece/Insert';
  static const insertFavouritePieceForCurrentUser =
      'FavouritePiece/InsertForCurrentUser';
  static const updateFavouritePiece = 'FavouritePiece/Update';
  static const deleteFavouritePiece = 'FavouritePiece/Delete/';
  static const deleteFavouritePieceRange = 'FavouritePiece/DeleteRange';

  /// Rating
  static const getAllRating = 'Rating/GetAll';
  static const getRatingById = 'Rating/GetById/';
  static const getRatingByBranchIdForCurrentUser =
      'Rating/GetByBranchIdForCurrentUser/';
  // static const getAllRatingForCurrentUser ='FavouritePiece/GetAllForCurrentUser';
  static const insertRating = 'Rating/Insert';
  static const insertRatingForCurrentUser = 'Rating/InsertForCurrentUser';
  static const updateRating = 'Rating/Update';
  static const deleteRating = 'Rating/Delete/';
  static const deleteRatingRange = 'Rating/DeleteRange';
  /*static const getCategoryCount ='Category/GetCount';
  static const getAllPaginatedCategories ='Category/GetAllPaginated?';*/
  /*static const getOrderCount ='Order/GetCount';
  static const getAllPaginatedOrder ='Order/GetAllPaginated?';*/
  ///  Branch Service EndPoints
  static const getAllBranchService = 'BranchService/GetAll';
  static const getBranchServiceById = 'BranchService/GetById/';
  static const insertBranchService = 'BranchService/Insert';
  static const updateBranchService = 'BranchService/Update';
  static const deleteBranchService = 'BranchService/Delete/';
  static const getBranchServiceCount = 'BranchService/GetCount';
  static const getAllPaginatedBranchService = 'BranchService/GetAllPaginated?';
  static const getBranchServiceByServiceId = 'BranchService/GetByService/';

  ///  Company EndPoints
  static const getAllCompanies = 'Company/GetAll';
  static const getCompanyById = 'Company/GetById/';
  static const insertCompany = 'Company/Insert';
  static const updateCompany = 'Company/Update';
  static const deleteCompany = 'Company/Delete/';
  static const getCompanyCount = 'Company/GetCount';
  static const getAllPaginatedCompany = 'Company/GetAllPaginated?';

  ///  Laundry EndPoints
  static const getAllLaundries = 'Laundry/GetAll';
  static const getLaundryById = 'Laundry/GetById/';
  static const insertLaundry = 'Laundry/Insert';
  static const updateLaundry = 'Laundry/Update';
  static const deleteLaundry = 'Laundry/Delete/';
  static const getLaundryCount = 'Laundry/GetCount?'; // filter=s
  static const getAllPaginatedLaundry = 'Laundry/GetAllPaginated?';

  ///  MainSection EndPoints
  static const getAllMainSection = 'MainSection/GetAll';
  static const getMainSectionById = 'MainSection/GetById/';
  static const insertMainSection = 'MainSection/Insert';
  static const updateMainSection = 'MainSection/Update';
  static const deleteMainSection = 'MainSection/Delete/';
  static const getMainSectionCount = 'MainSection/GetCount?'; // filter=s
  static const getAllPaginatedMainSection = 'MainSection/GetAllPaginated?';

  ///  PieceType EndPoints
  static const getAllPieceType = 'PieceType/GetAll';
  static const getPieceTypeById = 'PieceType/GetById/';
  static const insertPieceType = 'PieceType/Insert';
  static const updatePieceType = 'PieceType/Update';
  static const deletePieceType = 'PieceType/Delete/';
  static const getPieceTypeCount = 'PieceType/GetCount?'; // filter=s
  static const getAllPaginatedPieceType = 'PieceType/GetAllPaginated?';

  ///  Region EndPoints
  static const getAllRegion = 'Region/GetAll';
  static const getRegionById = 'Region/GetById/';
  static const getRegionByName = 'Region/GetByName/';
  static const insertRegion = 'Region/Insert';
  static const updateRegion = 'Region/Update';
  static const deleteRegion = 'Region/Delete/';
  static const getRegionCount = 'Region/GetCount?'; // filter=s
  static const getAllPaginatedRegion = 'Region/GetAllPaginated?';

  ///  City EndPoints
  static const getAllCity = 'City/GetAll';
  static const getCityById = 'City/GetById/';
  static const insertCity = 'City/Insert';
  static const updateCity = 'City/Update';
  static const deleteCity = 'City/Delete/';
  static const getCityCount = 'City/GetCount?'; // filter=s
  static const getCityByName = 'City/GetByName/';
  static const getAllPaginatedCity = 'City/GetAllPaginated?';

  ///  UserCoupon EndPoints
  static const getAllUserCoupon = 'UserCoupon/GetAll';
  static const getUserCouponById = 'UserCoupon/GetById/';
  static const insertUserCoupon = 'UserCoupon/Insert';
  static const updateUserCoupon = 'UserCoupon/Update';
  static const deleteUserCoupon = 'UserCoupon/Delete/';

  ///  OfferCoupon EndPoints
  static const getAllCoupon = 'Coupon/GetAll';
  static const getCouponById = 'Coupon/GetById/';
  static const getCouponByCode = 'Coupon/GetByCode/';
  static const insertCoupon = 'Coupon/Insert';
  static const updateCoupon = 'Coupon/Update';
  static const deleteCoupon = 'Coupon/Delete/';
  /*static const getUserCouponCount ='City/GetCount?';// filter=s
  static const getAllPaginatedUserCoupon ='City/GetAllPaginated?';*/
  ///  MostOrdered EndPoints
  static const getAllMostOrdered = 'MostOrdered/GetAll';
  static const getMostOrderedById = 'MostOrdered/GetById/';
  static const insertMostOrdered = 'MostOrdered/Insert';
  static const updateMostOrdered = 'MostOrdered/Update';
  static const deleteMostOrdered = 'MostOrdered/Delete/';
  static const getMostOrderedCount = 'MostOrdered/GetCount'; // filter=s
  static const getMostOrderedCountForCurrentUser =
      'MostOrdered/GetCountForCurrentUser?'; // filter=s
  static const getAllPaginatedMostOrdered = 'MostOrdered/GetAllPaginated?';
  static const getAllPaginatedMostOrderedForCurrentUser =
      'MostOrdered/GetAllPaginatedForCurrentUser?';

  ///  Service EndPoints
  static const getAllService = 'Service/GetAll';
  static const getAllServiceByBranchIdAndMainSectionId =
      'Service/GetAllByBranchIdAndMainSectionId/';
  static const getAllServiceItemsByBranchIdAndMainSectionIdAndServiceId =
      'Service/GetAllServiceItemsByBranchIdAndMainSectionIdAndServiceId/';
  static const getServiceById = 'Service/GetById/';
  static const insertService = 'Service/Insert';
  static const updateService = 'Service/Update';
  static const deleteService = 'Service/Delete/';
  static const getServiceCount = 'Service/GetCount';
  static const getServiceCountByCategoryId = 'Service/GetCountByCategoryId?';
  static const getAllPaginatedService = 'Service/GetAllPaginated?';
  static const getAllPaginatedServiceByCategoryId =
      'Service/GetAllPaginatedByCategoryId?';

  ///  Package EndPoints
  static const getAllPackage = 'Package/GetAll';
  static const getPackageById = 'Package/GetById/';
  static const insertPackage = 'Package/Insert';
  static const updatePackage = 'Package/Update';
  static const deletePackage = 'Package/Delete/';
  static const getPackageCount = 'Package/GetCount';
  static const getAllPaginatedPackage = 'Package/GetAllPaginated?';

  ///  CustomPackage EndPoints
  static const getAllCustomPackage = 'CustomPackage/GetAll';
  static const getCustomPackageById = 'CustomPackage/GetById/';
  static const insertCustomPackage = 'CustomPackage/Insert';
  static const updateCustomPackage = 'CustomPackage/Update';
  static const deleteCustomPackage = 'CustomPackage/Delete/';
  static const getCustomPackageCount = 'CustomPackage/GetCount?';
  static const getRejectedCustomPackageCount =
      'CustomPackage/GetRejectedCount?';
  static const getPendingCustomPackageCount = 'CustomPackage/GetPendingCount?';
  static const getAcceptedCustomPackageCount =
      'CustomPackage/GetAcceptedCount?';
  static const getAllPaginatedCustomPackage = 'CustomPackage/GetAllPaginated?';
  static const getAllPaginatedAcceptedCustomPackage =
      'CustomPackage/GetAllAcceptedPaginated?';
  static const getAllPaginatedPendingCustomPackage =
      'CustomPackage/GetAllPendingPaginated?';
  static const getAllPaginatedRejectedCustomPackage =
      'CustomPackage/GetAllRejectedPaginated?';
  static const insertCustomPackageForCurrentUser =
      'CustomPackage/InsertForCurrentUser';
  static const acceptPackage = 'CustomPackage/AcceptPackage';
  static const rejectPackage = 'CustomPackage/RejectPackage';
  // filter=s&page=1&pageSize=2
  ///  Subscription EndPoints
  static const getAllSubscriptionForCurrentUser =
      'Subscription/GetAllForCurrentUser';
  static const getAllSubscription = 'Subscription/GetAll';
  static const getSubscriptionById = 'Subscription/GetById/';
  static const insertSubscription = 'Subscription/Insert';
  static const insertSubscriptionForCurrentUser =
      'Subscription/InsertForCurrentUser';

  // static const updatePackage = 'Package/Update';
  static const deleteSubscription = 'Subscription/Delete/';
  // static const getPackageCount ='Package/GetCount';
  static const checkRemainingPieces = 'Subscription/CheckRemainingPieces?';
  // PackageId=0&userId=0&BranchServiceId=0&MainSectionId=0&PieceTypeId=0
  static const getSubscriptionByUser = 'Subscription/GetByUser/';
  static const checkRemainingDeliveries =
      'Subscription/CheckRemainingDeliveries/';
  static const getActiveSubscription = ' Subscription/GetActiveSubscription';

  /// Profile EndPoints
  static const getProfileByCurrentUser = 'User/GetForCurrentUser';
  static const updateProfileForCurrentUser = 'User/UpdateProfileForCurrentUser';
  static const getProfileById = 'User/GetById/';

  /* static const getBranchByIdWithAnswers ='Exam/GetByIdWithAnswers/';
  static const getFilteredBranchForUsers ='Exam/GetFilteredForUser/';
  ///  StudentExamPayment EndPoints
  static const insertStudentExamPayment = 'StudentExamPayment/Insert';
  ///  Student Exam Answer EndPoints
  static const getAllStudentExamAnswer ='StudentExamAnswer/GetAll';
  static const getStudentExamAnswerById ='StudentExamAnswer/GetById/';
  static const insertStudentExamAnswer = 'StudentExamAnswer/Insert';
  static const updateStudentExamAnswer = 'StudentExamAnswer/Update';
  static const deleteStudentExamAnswer = 'StudentExamAnswer/Delete/';
  static const isUserAlreadyTakeExam = 'StudentExamAnswer/IsUserAlreadyTakeExam/';
  static const getStudentExamAnswerForView = 'StudentExamAnswer/GetForView/';
  static const getAllPaginatedBranch = 'StudentExamAnswer/GetAllPaginated?';
  static const getStudentExamAnswerCount ='StudentExamAnswer/GetCount';*/
  /* ///  HomeWork EndPoints
  static const getAllHomeWork ='HomeWork/GetAll';
  static const getHomeWorkById ='HomeWork/GetById/';
  static const insertHomeWork = 'HomeWork/Insert';
  static const updateHomeWork = 'HomeWork/Update';
  static const deleteHomeWork = 'HomeWork/Delete/';
  static const getHomeWorkCount ='HomeWork/GetCountByCourseId?Id=';
  static const getAllPaginatedHomeWorkByCourseId ='HomeWork/GetAllPaginatedByCourseId?Id=';
  static const getAllPaginatedHomeWorkForUser ='HomeWork/GetAllPaginatedForUser?';
  static const getHomeWorkCountForUser= 'HomeWork/GetCountForUser';
  ///  Home Work Answer EndPoints
  static const getAllStudentHomeWorkAnswer ='StudentHomeWorkAnswer/GetAll';
  static const getStudentHomeWorkAnswerById ='StudentHomeWorkAnswer/GetById/';
  static const getStudentHomeWorkAnswerForView = 'StudentHomeWorkAnswer/GetForView/';
  static const insertStudentHomeWorkAnswer = 'StudentHomeWorkAnswer/Insert';
  static const updateStudentHomeWorkAnswer = 'StudentHomeWorkAnswer/Update';
  static const deleteStudentHomeWorkAnswer = 'StudentHomeWorkAnswer/Delete/';
  static const isUserAlreadyTakeHomeWork = 'StudentHomeWorkAnswer/IsUserAlreadyTakeHomeWork/';
  static const getStudentHomeWorkAnswerCountForUser ='StudentHomeWorkAnswer/GetCountByUser';
  static const getAllPaginatedStudentHomeWorkAnswerForUser ='StudentHomeWorkAnswer/GetAllPaginatedByUser?';

  ///  Cinema History EndPoints
  static const getAllCinemaHistory ='CinemaHistory/GetAll';
  static const getCinemaHistoryById ='CinemaHistory/GetById/';
  static const insertCinemaHistory = 'CinemaHistory/Insert';
  static const updateCinemaHistory = 'CinemaHistory/Update';
  static const deleteCinemaHistory = 'CinemaHistory/Delete/';
  static const getAllCinemaHistoryByYear ='CinemaHistory/GetAllByYear/';

  ///  Cinema History EndPoints
  static const getAllCountriesIncludedCinemaYear ='CinemaYear/GetAllCountriesIncludedCinemaYear';
  static const getAllCinemaYearByCountryId ='CinemaYear/GetAllByCountry/';
  /*static const insertCinemaHistory = 'CinemaHistory/Insert';
  static const updateCinemaHistory = 'CinemaHistory/Update';
  static const deleteCinemaHistory = 'CinemaHistory/Delete/';
  static const getAllCinemaHistoryByYear ='CinemaHistory/GetAllByYear/';*/
  ///  Courses EndPoints
  static const getAllCourses ='Course/GetAll';
  static const getFilteredCourseForStudent ='Course/GetFilteredForStudent/';
  static const getCourseCountForStudent = 'Course/GetCountForStudent';
  static const getCourseById ='Course/GetById/';
  static const  getApplicationCourseByUserId = 'ApplicationCourse/GetByUserId?';
  static const updateApplicationCourse = 'ApplicationCourse/Update';
  static const insertCourse = 'Course/Insert';
  static const updateCourse = 'Course/Update';
  static const deleteCourse = 'Course/Delete/';
  // Course/GetFilteredForStudent/
  ///  Course Notes EndPoints
  static const getAllCourseNote ='CourseNote/GetAll';
  static const getCourseNoteById ='CourseNote/GetByCourseId/';
  static const insertCourseNote = 'CourseNote/Insert';
  static const updateCourseNote = 'CourseNote/Update';
  static const deleteCourseNote = 'CourseNote/Delete/';
  ///  Course Requirement EndPoints
  static const getAllCourseRequirement ='CourseRequirement/GetAll';
  static const getCourseRequirementById ='CourseRequirement/GetByCourseId?Id=';
  static const insertCourseRequirement = 'CourseRequirement/Insert';
  static const updateCourseRequirement = 'CourseRequirement/Update';
  static const deleteCourseRequirement = 'CourseRequirement/Delete/';

  ///  Course Time Line EndPoints
  static const getAllCourseTimeLine ='CourseTimeLine/GetAll';
  static const getCourseTimeLineById ='CourseTimeLine/GetByCourseId/';
  static const insertCourseTimeLine = 'CourseTimeLine/Insert';
  static const updateCourseTimeLine = 'CourseTimeLine/Update';
  static const deleteCourseTimeLine = 'CourseTimeLine/Delete/';
  static const getAllPaginatedCourseTimeLineByCourseId ='HomeWork/GetAllPaginatedByCourseId?Id=';
  ///  Course Content EndPoints
  static const getAllCourseContent ='CourseContent/GetAll';
  static const getCourseContentById ='CourseContent/GetByCourseId/';
  static const insertCourseContent = 'CourseContent/Insert';
  static const updateCourseContent = 'CourseContent/Update';
  static const deleteCourseContent = 'CourseContent/Delete/';
  static const getAllPaginatedCourseContentByCourseId ='HomeWork/GetAllPaginatedByCourseId?Id=';
  ///  Cashier Shifts EndPoints
   static const getAllCashierShifts='CashierSession/GetAll';
   static const getCashierShiftById='CashierSession/GetById/';
   static const insertCashierShift='CashierSession/Insert';
   static const updateCashierShift='CashierSession/Update';
   static const deleteCashierShift='CashierSession/Delete/';
  ///  Cashier Machine EndPoints
  static const getAllCashierMachine='CashRegister/GetAll';
  static const getCashierMachineById='CashRegister/GetById/';
  static const insertCashierMachine='CashRegister/Insert';
  static const updateCashierMachine='CashRegister/Update';
  static const deleteCashierMachine='CashRegister/Delete/';
  ///  Work Shift EndPoints
  static const getAllWorkShift='CashierWorkShift/GetAll';
  static const getWorkShiftById='CashierWorkShift/GetById/';
  static const insertWorkShift='CashierWorkShift/Insert';
  static const updateWorkShift='CashierWorkShift/Update';
  static const deleteWorkShift='CashierWorkShift/Delete/';
 /* static const getAllCampEvaluationByCampId="EvaluationCamp/GetAllByCampIdId";
  static const getAllEventEvaluations="Evaluation/GetAllByEventId/";*/
 ///  Config Pos EndPoints
 static const updateConfigPos ='ConfigPoS/Update';
 static const getFirstConfigPos ='ConfigPoS/GetFirst';
  ///  Config Purchases EndPoints
  static const updateConfigPurchases ='ConfigPurchases/Update';
  static const getFirstConfigPurchases ='ConfigPurchases/GetFirst';
  /// Invoices EndPoints
  static const getAllInvoicesByCompanyId="Invoice/GetAll/";
  static const insertInvoice="Invoice/Insert/";
  static const getInvoiceById="Invoice/GetById/";
  static const updateInvoice="Invoice/Update";
  static const deleteInvoice='Invoice/Delete/';
  static const invoiceGetLastCode = 'Invoice/GetLastCode/';
  static const invoiceUploadExcel ='Invoice/UploadExcel/';
  static const invoiceSend ='Invoice/Send/';
  ///  Currency EndPoints
  static const getAllCurrencyByCompanyId="Currency/GetAll/";
  static const getCurrencyById="Currency/GetById/";
///  CostCenter EndPoints
  static const getAllCostElementByCompanyId="CostElement/GetAll/";
  static const getCostElementById="CostElement/GetById/";
 /*  ///  Category EndPoints
  static const getAllCategories="Category/GetAll";
  static const getCategoryById="Category/GetById/";*/
  ///  Brand EndPoints
  static const getAllBrand="Brand/GetAll";
  static const getBrandById="Brand/GetById/";
  ///  TaxType EndPoints
  static const getAllTaxType="TaxType/GetAll";
  static const getTaxTypeById="TaxType/GetById/";
  ///  PaymentPlan EndPoints
  static const getAllPaymentPlan="PaymentPlan/GetAll";
  static const getPaymentPlanById="PaymentPlan/GetById/";
  ///  PaymentPlan EndPoints
  static const getAllPaymentType="PaymentType/GetAll";
  static const getPaymentTypeById="PaymentType/GetById/";
  ///  Supplier EndPoints
  static const getAllSupplierByCompanyId="Supplier/GetAll/";
  static const getSupplierById="Supplier/GetById/";
  static const insertSupplier = "Supplier/Insert/";
  static const updateSupplier = "Supplier/Update";
  static const deleteSupplier = "Supplier/Delete/";
  ///  WarHouse EndPoints
  static const getAllWarHouse="warehouse/GetAll";
  static const getWarHouseById="warehouse/GetById/";
  /// Application Form
  static const getAllApplicationForm ='ApplicationForm/GetAll';
  static const insertApplicationForm ='ApplicationForm/Insert';
  static const insertAndReturnApplicationFormIdWithoutUser ='ApplicationForm/InsertAndReturnIdWithoutUser';
  static const getApplicationFormById ='ApplicationForm/GetById/';
  static const getStudentProfile ='ApplicationForm/GetStudentProfile';
  static const updateApplicationForm = 'ApplicationForm/Update';
  static const updateProfile = 'ApplicationForm/UpdateProfile';
  static const changeEmail = 'ApplicationForm/ChangeEmail';
  static const changePassword = 'ApplicationForm/ChangePassword';
  static const deleteApplicationFormById = 'ApplicationForm/Delete?Id=';
  static const enrollCertificateApplicationForm = 'ApplicationForm/EnrollCertificate';


  ///  Messages EndPoints
  static const getSentFilteredMessage ='Message/GetSentFiltered';
  static const getSentMessageCount ='Message/GetSentCount';
  static const getInboxFilteredMessage = 'Message/GetInboxFiltered';
  static const getInboxMessageCount = 'Message/GetInboxCount';
  static const deleteMessage = 'Message/Delete/';
  static const uploadMessageFile ='Message/UploadFile';
  static const insertMessage ='Message/Insert';
  static const getMessageById ='Message/GetById/';
  /// Posts EndPoints
  static const getAllPaginatedPost = 'Post/GetAllPaginated?';
  static const getAllPost = 'Post/GetAll';
  static const getPostById ='Post/GetById/';
  static const insertPost = 'Post/Insert';
  static const updatePost = 'Post/Update';
  static const deletePost = 'Post/Delete/';
  static const getPostCount ='Post/GetCount';
  /// Posts Like EndPoints
  static const insertPostLike = 'PostLike/Insert/';
  static const dislikePost = 'PostLike/DisLike/';
  static const getAllPostLikePost ='PostLike/GetAll';
  static const getPostLikeById = 'PostLike/GetById/';
  static const deletePostLike = 'PostLike/Delete/';

  /// Post Comment EndPoints
  static const getAllPostCommentByPostId = 'PostComment/getAllByPost/';
  static const insertPostComment = 'PostComment/Insert';
  static const updatePostComment = 'PostComment/Update';
  static const getAllPostComment = 'PostComment/GetAll';
  static const getPostCommentCount ='PostComment/GetCount?postId=';


  /// Post Category EndPoints
  static const getAllPostCategory = 'PostCategory/GetAll';
  static const getPostCategoryById ='PostCategory/GetById/';
  /// Application Notes EndPoints
  static const getAllApplicationNote = 'ApplicationNotes/GetAll';
  static const getApplicationNoteById ='ApplicationNotes/GetById?Id=';
  /// Application Payment EndPoints
  static const insertApplicationPaymentWithoutUser = 'ApplicationPayment/InsertWithoutUser';*/
}
