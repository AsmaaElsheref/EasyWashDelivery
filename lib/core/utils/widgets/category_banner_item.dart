/*import 'package:easy_localization/easy_localization.dart';
import 'package:easy_washing_user/feature/banner/data/models/get_banner_model.dart';
import 'package:flutter/material.dart';

import '../../../feature/service/presentation/views/service_details_screen.dart';

/// --- 2. Service Banner Card ---
class CategoryBannerItem extends StatelessWidget {
  final GetActiveBannerModel bannerModel; // Replace 'dynamic' with your Service Model
  const CategoryBannerItem({super.key, required this.bannerModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      /*GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ServiceDetailsScreen(
              serviceId: bannerModel.id!,
              heroTag: "banner_${bannerModel.id}",
            ),
          ),
        ),
        child:*/
      child:  ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(bannerModel.imageUrl ?? "", fit: BoxFit.cover),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withOpacity(0.75), Colors.transparent],
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: bannerModel.isActive == true ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    bannerModel.isActive == true ? "نشط".tr(): "غير نشط".tr(),
                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bannerModel.title ?? "",
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    /*const SizedBox(height: 4),
                    Text(
                      "${bannerModel.estimatedTime ?? 0} دقيقة",
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
                    ),*/
                  ],
                ),
              ),
            ],
          ),
        ),

    );
  }
}*/