import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme.dart';
import '../../../../chat/chat_launcher.dart';
import '../../../../profile/data/models/delivery_representative_model.dart';
import '../../manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../manager/get_current_user_cubit/get_current_user_state.dart';
import 'delete_account_tile.dart';

String? _representativeNameForLocale({
  required DeliveryRepresentativeModel representative,
  required bool isArabic,
}) {
  final preferredName =
      isArabic ? representative.nameAr : representative.nameEn;
  final fallbackName = isArabic ? representative.nameEn : representative.nameAr;

  if (preferredName?.trim().isNotEmpty == true) {
    return preferredName!.trim();
  }
  if (fallbackName?.trim().isNotEmpty == true) {
    return fallbackName!.trim();
  }
  return null;
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<GetCurrentUserCubit>().getCurrentUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GetCurrentUserCubit, GetCurrentUserState>(
        builder: (context, state) {
          if (state is GetCurrentUserLoading ||
              state is GetCurrentUserInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is GetCurrentUserFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(state.errMessage),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed:
                        () =>
                            context
                                .read<GetCurrentUserCubit>()
                                .getCurrentUser(),
                    child: Text('إعادة المحاولة'.tr()),
                  ),
                ],
              ),
            );
          }
          final rep = (state as GetCurrentUserSuccess).representative;
          return _ProfileBody(representative: rep);
        },
      ),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  final DeliveryRepresentativeModel representative;

  const _ProfileBody({required this.representative});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final fallbackName = isArabic ? 'غير محدد' : 'Not specified';
    final displayName =
        _representativeNameForLocale(
          representative: representative,
          isArabic: isArabic,
        ) ??
        fallbackName;
    final String initial = displayName.characters.first;

    return SingleChildScrollView(
      child: Column(
        children: [
          // --- Header ---
          Container(
            height: 220,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryColor, secondaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        backgroundImage:
                            (representative.personalImage?.isNotEmpty == true)
                                ? NetworkImage(representative.personalImage!)
                                : null,
                        child:
                            (representative.personalImage == null ||
                                    representative.personalImage!.isEmpty)
                                ? Text(
                                  initial,
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                    color: primaryColor,
                                  ),
                                )
                                : null,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        displayName,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "مندوب توصيل".tr(),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // --- Personal Info ---
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildProfileItem(
                          Icons.phone,
                          "رقم الهاتف".tr(),
                          representative.phoneNumber ?? '-',
                        ),
                        const Divider(),
                        _buildProfileItem(
                          Icons.email,
                          "البريد الإلكتروني".tr(),
                          representative.email ?? '-',
                        ),
                        const Divider(),
                        _buildProfileItem(
                          Icons.location_city,
                          "المدينة".tr(),
                          representative.city ?? '-',
                        ),
                        const Divider(),
                        _buildProfileItem(
                          Icons.map,
                          "المنطقة".tr(),
                          representative.region ?? '-',
                        ),
                        const Divider(),
                        _buildProfileItem(
                          Icons.flag,
                          "الجنسية".tr(),
                          representative.nationality ?? '-',
                        ),
                        const Divider(),
                        _buildProfileItem(
                          Icons.cake,
                          "تاريخ الميلاد".tr(),
                          representative.birthDate != null
                              ? DateFormat(
                                'yyyy-MM-dd',
                              ).format(representative.birthDate!)
                              : '-',
                        ),
                        const Divider(),
                        _buildProfileItem(
                          Icons.account_balance,
                          "رقم الآيبان".tr(),
                          representative.ibanNo ?? '-',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // --- Chat & Support ---
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.forum_outlined, color: primaryColor),
                    title: Text(
                      "الدردشة والدعم".tr(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "محادثات العميل والمغسلة والدعم الفني".tr(),
                      style: const TextStyle(fontSize: 11),
                    ),
                    trailing: const Icon(Icons.chevron_left, size: 20),
                    onTap: () => ChatLauncher.openInbox(context),
                  ),
                ),
                const SizedBox(height: 16),

                // --- Vehicle Info ---
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "معلومات المركبة".tr(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildVehicleInfo(
                          "نوع المركبة".tr(),
                          representative.deliveryVehicle ?? '-',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // --- Documents ---
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "المستندات".tr(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildDocumentItem(
                          context,
                          "رخصة القيادة".tr(),
                          Icons.directions_car,
                          representative.drivingLicenseImage,
                        ),
                        _buildDocumentItem(
                          context,
                          "الإقامة / الهوية".tr(),
                          Icons.badge,
                          representative.residenceImage,
                        ),
                        _buildDocumentItem(
                          context,
                          "مستند الحساب البنكي".tr(),
                          Icons.account_balance_wallet,
                          representative.bankAccountDocumentImage,
                        ),
                        _buildDocumentItem(
                          context,
                          "صورة المركبة".tr(),
                          Icons.motorcycle,
                          representative.deliveryVehicleImage,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Card(child: DeleteAccountTile()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: primaryColor),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildDocumentItem(
    BuildContext context,
    String title,
    IconData icon,
    String? imageUrl,
  ) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title),
      trailing:
          imageUrl != null && imageUrl.isNotEmpty
              ? const Icon(Icons.check_circle, color: Colors.green, size: 20)
              : const Icon(Icons.cancel, color: Colors.red, size: 20),
      onTap: () {
        if (imageUrl != null && imageUrl.isNotEmpty) {
          _showImageDialog(context, title, imageUrl);
        }
      },
    );
  }

  void _showImageDialog(BuildContext context, String title, String imageUrl) {
    showDialog(
      context: context,
      builder:
          (_) => Dialog(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  title: Text(title),
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder:
                      (_, __, ___) => const Padding(
                        padding: EdgeInsets.all(16),
                        child: Icon(
                          Icons.broken_image,
                          size: 64,
                          color: Colors.grey,
                        ),
                      ),
                ),
              ],
            ),
          ),
    );
  }
}
