import '../data/models/delivery_representative_model.dart';

bool hasValidText(String? value) => value != null && value.trim().isNotEmpty;

String? representativeNameForLocale({
  String? nameAr,
  String? nameEn,
  required bool isArabic,
}) {
  final preferredName = isArabic ? nameAr : nameEn;
  final fallbackName = isArabic ? nameEn : nameAr;
  if (hasValidText(preferredName)) return preferredName!.trim();
  if (hasValidText(fallbackName)) return fallbackName!.trim();
  return null;
}

List<String> representativeDisplayNames({String? nameAr, String? nameEn}) {
  final names = <String>[];
  if (hasValidText(nameAr)) names.add(nameAr!.trim());
  if (hasValidText(nameEn)) {
    final englishName = nameEn!.trim();
    if (!names.contains(englishName)) names.add(englishName);
  }
  return names;
}

class RepresentativePricingPolicy {
  const RepresentativePricingPolicy._();

  /// 0 => Salary Representative (مندوب راتب) - لا يرى تكلفة التوصيل.
  /// 1 => Order Representative (مندوب طلبات).
  static bool isSalaryRepresentative(DeliveryRepresentativeModel representative) =>
      representative.accountType == 0;

  static bool canSeeItemPrices(DeliveryRepresentativeModel representative) {
    if (representative.isCompanyLogistics == true) return false;
    return representative.isIndividual == true;
  }

  static bool canSeeDeliveryFee(DeliveryRepresentativeModel representative) {
    if (representative.isCompanyLogistics == true) return false;
    // مندوب الراتب لا يظهر له تكلفة التوصيل في أي شاشة.
    if (isSalaryRepresentative(representative)) return false;
    return representative.isIndividual == true;
  }

  /// نسخة آمنة للاستخدام في الواجهات قبل تحميل بيانات المستخدم.
  static bool canSeeDeliveryFeeFor(DeliveryRepresentativeModel? representative) =>
      representative != null && canSeeDeliveryFee(representative);

  static bool canSeeServicePrices(DeliveryRepresentativeModel representative) =>
      false;
}
