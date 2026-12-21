/*import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../feature/banner/data/models/get_banner_model.dart';

/// Banner card widget
class BannerCard extends StatelessWidget {
  final GetActiveBannerModel banner; // Replace with your banner model type
  const BannerCard({Key? key, required this.banner}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    String getBannerStatus(GetActiveBannerModel banner, bool isArabic) {
      if (banner.isActive == true) {
        return isArabic ? "نشط الآن" : "Active";
      }

      final now = DateTime.now();

      if (banner.startDate != null) {
        final start = DateTime.parse(banner.startDate!);
        if (now.isBefore(start)) {
          return isArabic ? "قريباً" : "Coming Soon";
        }
      }

      if (banner.endDate != null) {
        final end = DateTime.parse(banner.endDate!);
        if (now.isAfter(end)) {
          return isArabic ? "انتهى" : "Expired";
        }
      }

      return isArabic ? "غير نشط" : "Inactive";
    }
    String getBannerDuration(GetActiveBannerModel banner, bool isArabic) {
      if (banner.startDate == null || banner.endDate == null) {
        return "";
      }

      final start = DateTime.parse(banner.startDate!);
      final end = DateTime.parse(banner.endDate!);

      final duration = end.difference(start);

      final days = duration.inDays;
      final hours = duration.inHours % 24;

      if (isArabic) {
        return "$days يوم $hours ساعة";
      } else {
        return "$days d $hours h";
      }
    }
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(horizontal: 5.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        image: DecorationImage(
          image: NetworkImage(banner.imageUrl ?? ""),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withOpacity(0.7),
              Colors.transparent,
            ],
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                /// Banner Status
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: banner.isActive == true ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    getBannerStatus(banner, isArabic),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                /// Duration
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Iconsax.timer_1, size: 12, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        getBannerDuration(banner, isArabic),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0274C6), Color(0xFF55D0DF)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Iconsax.flash_1, size: 14, color: Colors.white),
                  const SizedBox(width: 6),
                  Text(
                    banner.title ?? "",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Text(
              banner.title ?? "",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Tajawal',
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "عرض خاص لفترة محدودة".tr(),
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/