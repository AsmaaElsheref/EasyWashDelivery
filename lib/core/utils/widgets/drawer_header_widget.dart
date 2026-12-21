import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';

class DrawerHeaderWidget extends StatefulWidget {
  const DrawerHeaderWidget({super.key});

  @override
  State<DrawerHeaderWidget> createState() => _DrawerHeaderWidgetState();
}

class _DrawerHeaderWidgetState extends State<DrawerHeaderWidget> {
  @override
  void initState() {
    super.initState();

    context.read<GetCurrentUserCubit>().getCurrentUser();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCurrentUserCubit, GetCurrentUserState>(
      builder: (context, state) {
        String? name;
        String? image;

        if (state is GetCurrentUserSuccess) {
          final representative = state.representative;
          final isArabic = context.locale.languageCode == 'ar';
          final preferredName =
              isArabic ? representative.nameAr : representative.nameEn;
          final fallbackName =
              isArabic ? representative.nameEn : representative.nameAr;

          name =
              preferredName?.trim().isNotEmpty == true
                  ? preferredName!.trim()
                  : fallbackName?.trim().isNotEmpty == true
                  ? fallbackName!.trim()
                  : null;

          image = representative.personalImage;
        }

        return DrawerHeader(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0274C6), Color(0xFF55D0DF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              /// PROFILE IMAGE
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                backgroundImage:
                    image != null && image.isNotEmpty
                        ? NetworkImage(image)
                        : null,

                child:
                    (image == null || image.isEmpty)
                        ? Text(
                          name != null && name.isNotEmpty ? name[0] : "",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0274C6),
                          ),
                        )
                        : null,
              ),

              const SizedBox(height: 10),

              /// NAME
              Text(
                name ?? "",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              /// ROLE
              Text(
                "مندوب توصيل".tr(),
                style: const TextStyle(fontSize: 14, color: Colors.white70),
              ),
            ],
          ),
        );
      },
    );
  }
}

/*class DrawerHeaderWidget extends StatefulWidget {
  const DrawerHeaderWidget({super.key});

  @override
  State<DrawerHeaderWidget> createState() =>
      _DrawerHeaderWidgetState();
}

class _DrawerHeaderWidgetState
    extends State<DrawerHeaderWidget> {

  @override
  void initState() {
    super.initState();

    context.read<GetCurrentUserCubit>().getCurrentUser();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCurrentUserCubit, GetCurrentUserState>(
      builder: (context, state) {

        String name = "محمد علي";
        String? image;

        if (state is GetCurrentUserSuccess) {
          final representative = state.representative;

          name = representative.nameAr ??
              representative.nameEn ??
              "مندوب";

          image = representative.personalImage;
        }

        return DrawerHeader(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF0274C6),
                Color(0xFF55D0DF),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [

              /// PROFILE IMAGE
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                backgroundImage:
                image != null && image.isNotEmpty
                    ? NetworkImage(image)
                    : null,

                child: image == null || image.isEmpty
                    ? Text(
                  name.isNotEmpty
                      ? name[0]
                      : "م",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0274C6),
                  ),
                )
                    : null,
              ),

              const SizedBox(height: 10),

              /// NAME
              Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              /// ROLE
              Text(
                "مندوب توصيل".tr(),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}*/
/// Original Drawer Header Widget
/*class DrawerHeaderWidget extends StatefulWidget {
  const DrawerHeaderWidget({super.key});

  @override
  State<DrawerHeaderWidget> createState() => _DrawerHeaderWidgetState();
}

class _DrawerHeaderWidgetState extends State<DrawerHeaderWidget> {
  @override
  void initState() {
    super.initState();
    context.read<GetCurrentUserCubit>().getCurrentUser();
  }
  @override
  Widget build(BuildContext context) {
    return DrawerHeader(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF0274C6),
            const Color(0xFF55D0DF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Text(
              'م',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0274C6),
              ),
            ),
          ),
          SizedBox(height: 10),
          const  Text(
            'محمد علي',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            "مندوب توصيل".tr(),
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}*/
