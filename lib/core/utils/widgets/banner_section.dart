/*import 'package:easy_localization/easy_localization.dart';
import 'package:easy_washing_user/feature/banner/presentation/manager/get_banners_by_category_cubit/get_banners_by_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../feature/banner/presentation/manager/get_active_Banners_cubit/get_active_banners_cubit.dart';
import '../../../feature/banner/presentation/manager/get_active_Banners_cubit/get_active_banners_state.dart';
import '../../../feature/banner/presentation/manager/get_banners_by_category_cubit/get_banners_by_category_state.dart';
import 'banner_card.dart';

class BannersSection extends StatelessWidget {
  const BannersSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "العروض الحالية".tr(),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Tajawal',
                  color: Color(0xFF0274C6),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF55D0DF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Iconsax.flash, size: 14, color: Color(0xFF0274C6)),
                    const SizedBox(width: 4),
                    Text(
                      "محدودة".tr(),
                      style: const TextStyle(
                        color: Color(0xFF0274C6),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        /// BlocBuilder for banners
        BlocBuilder<GetBannersByCategoryCubit, GetBannersByCategoryState>(
          builder: (context, state) {
            if (state is GetBannersByCategoryLoading) {
              return const SizedBox(
                height: 180,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (state is GetBannersByCategoryFailure) {
              return SizedBox(
                height: 180,
                child: Center(child: Text(state.errMessage)),
              );
            }

            if (state is GetBannersByCategorySuccess) {
              final banners = state.activeBannersByCategoryList;

              if (banners.isEmpty) {
                return Container(
                  height: 180,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0274C6), Color(0xFF55D0DF)],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "لا يوجد عروض حالياً".tr(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Tajawal',
                      ),
                    ),
                  ),
                );
              }

              return CarouselSlider.builder(
                itemCount: banners.length,
                options: CarouselOptions(
                  height: 210,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 5),
                  enlargeCenterPage: true,
                  viewportFraction: 0.9,
                  autoPlayCurve: Curves.fastOutSlowIn,
                  scrollPhysics: const BouncingScrollPhysics(),
                ),
                itemBuilder: (context, index, realIndex) {
                  final banner = banners[index];
                  return BannerCard(banner: banner);
                },
              );
            }

            return const SizedBox();
          },
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}
*/
