import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../manager/message_file_upload_cubit/message_file_upload_cubit.dart';
import '../../manager/message_file_upload_cubit/message_file_upload_state.dart';

/*class UploadImageSection extends StatefulWidget {
  const UploadImageSection({super.key});

  @override
  State<UploadImageSection> createState() => _UploadImageSectionState();
}

class _UploadImageSectionState extends State<UploadImageSection> {
  void _showPreviewDialog(BuildContext context) {
    final cubit = context.read<UploadImageCubit>();

    showDialog(
      context: context,
      builder: (_) {
        return BlocConsumer<UploadImageCubit, UploadImageState>(
          listener: (context, state) {
            if (state is UploadImageSuccess) {
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("تم رفع الصورة ✅".tr())),
              );
            }

            if (state is UploadImageError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// 🖼️ preview
                  if (cubit.selectedImage != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        cubit.selectedImage!,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),

                  const SizedBox(height: 12),

                  /// 🔄 loading
                  if (state is UploadImageLoading)
                    const CircularProgressIndicator(),
                ],
              ),
              actions: [
                /// ❌ cancel
                TextButton(
                  onPressed: () {
                    cubit.clear();
                    Navigator.pop(context);
                  },
                  child: Text("إلغاء".tr()),
                ),

                /// ✅ confirm upload
                ElevatedButton(
                  onPressed: state is UploadImageLoading
                      ? null
                      : () async {
                    await cubit.uploadImage();
                  },
                  child: Text("رفع".tr()),
                ),
              ],
            );
          },
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UploadImageCubit, UploadImageState>(
      builder: (context, state) {
        final cubit = context.read<UploadImageCubit>();

        File? imageFile;
        String? imageUrl;
        bool isLoading = state is UploadImageLoading;

        if (state is UploadImagePicked) imageFile = state.file;
        if (state is UploadImageSuccess) imageUrl = state.imageUrl;

        return Container(
          padding: EdgeInsets.all(16.w),
          margin: EdgeInsets.only(top: 10.h),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.camera_alt, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text("صورة التحقق".tr(), style: TextStyle(fontSize: 16.sp)),
                ],
              ),

              SizedBox(height: 16.h),

              GestureDetector(
                onTap: cubit.pickFromCamera,
                child: CircleAvatar(
                  radius: 45.r,
                  backgroundImage:
                      imageFile != null ? FileImage(imageFile) : null,
                  child:
                      imageFile == null
                          ? Icon(Icons.camera_alt, size: 28.sp)
                          : null,
                ),
              ),

              SizedBox(height: 12.h),

              TextButton(
                onPressed: cubit.pickFromCamera,
                child: Text(
                  "تغيير الصورة".tr(),
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),

              SizedBox(height: 10.h),

              SizedBox(
                width: double.infinity,
                height: 45.h,
                child: ElevatedButton(
                  onPressed: () async {
                    final cubit = context.read<UploadImageCubit>();

                    await cubit.pickFromCamera();

                    if (cubit.selectedImage != null) {
                      _showPreviewDialog(context);
                    }
                  },
                  child: Text("اختيار صورة"),
                ),
                /* ElevatedButton(
                  onPressed: isLoading ? null : cubit.uploadImage,
                  child: isLoading
                      ? const CircularProgressIndicator()
                      : Text("رفع الصورة".tr(), style: TextStyle(fontSize: 14.sp)),
                ),*/
              ),

              if (imageUrl != null) ...[
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 18.sp),
                    SizedBox(width: 6.w),
                    Text("تم الرفع".tr(), style: TextStyle(fontSize: 13.sp)),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}*/
class UploadImageSection extends StatefulWidget {
  const UploadImageSection({super.key});

  @override
  State<UploadImageSection> createState() => _UploadImageSectionState();
}

class _UploadImageSectionState extends State<UploadImageSection>
    with WidgetsBindingObserver {
  bool _isRecovering = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _recoverLostCameraData());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _recoverLostCameraData();
    }
  }

  Future<void> _recoverLostCameraData() async {
    if (_isRecovering || !mounted) return;

    _isRecovering = true;
    try {
      final cubit = context.read<UploadImageCubit>();
      final recovered = await cubit.recoverLostData();

      if (!mounted) return;
      if (recovered && cubit.uploadedUrl == null) {
        await cubit.uploadImage();
      }
    } finally {
      _isRecovering = false;
    }
  }

  Future<void> _pickAndUpload() async {
    if (!mounted) return;
    await context.read<UploadImageCubit>().pickAndUploadFromCamera();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UploadImageCubit, UploadImageState>(
      listener: (context, state) {
        /// ✅ عند نجاح الرفع
        if (state is UploadImageSuccess) {
          print("📸 Image URL: ${state.imageUrl}");

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("تم رفع الصورة ✅".tr())),
          );
        }

        /// ❌ error
        if (state is UploadImageError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },

      child: BlocBuilder<UploadImageCubit, UploadImageState>(
        builder: (context, state) {
          final cubit = context.watch<UploadImageCubit>();

          final imageFile = cubit.selectedImage;
          final imageUrl =
          state is UploadImageSuccess ? state.imageUrl : null;
          final isLoading = state is UploadImageLoading;

          return Container(
            padding: EdgeInsets.all(16.w),
            margin: EdgeInsets.only(top: 10.h),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                /// 🔹 TITLE
                Row(
                  children: [
                    Icon(Icons.camera_alt, size: 20.sp),
                    SizedBox(width: 8.w),
                    Text(
                      "صورة التحقق".tr(),
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  ],
                ),

                SizedBox(height: 16.h),

                /// ================= AVATAR =================
                GestureDetector(
                  onTap: _pickAndUpload,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircleAvatar(
                        radius: 45.r,
                        backgroundColor: Colors.grey[200],
                        child: imageFile != null
                            ? ClipOval(
                                child: Image.file(
                                  imageFile,
                                  width: 90.r,
                                  height: 90.r,
                                  fit: BoxFit.cover,
                                  cacheWidth: 256,
                                  cacheHeight: 256,
                                ),
                              )
                            : Icon(Icons.camera_alt, size: 28.sp),
                      ),

                      /// 🔄 loading overlay
                      if (isLoading)
                        Container(
                          width: 90.r,
                          height: 90.r,
                          decoration: const BoxDecoration(
                            color: Colors.black26,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                SizedBox(height: 12.h),

                /// 🔁 CHANGE IMAGE
                TextButton(
                  onPressed: _pickAndUpload,
                  child: Text(
                    "تغيير الصورة".tr(),
                    style: TextStyle(fontSize: 14.sp),
                  ),
                ),

                /// ✅ SUCCESS STATE
                if (imageUrl != null) ...[
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle,
                          color: Colors.green, size: 18.sp),
                      SizedBox(width: 6.w),
                      Text(
                        "تم الرفع".tr(),
                        style: TextStyle(fontSize: 13.sp),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
/*class UploadImageSection extends StatefulWidget {
  const UploadImageSection({super.key});

  @override
  State<UploadImageSection> createState() => _UploadImageSectionState();
}

class _UploadImageSectionState extends State<UploadImageSection> {

  /// ================= PREVIEW DIALOG =================
  void _showPreviewDialog(BuildContext context) {
    final cubit = context.read<UploadImageCubit>();

    showDialog(
      context: context,
      builder: (_) {
        return BlocConsumer<UploadImageCubit, UploadImageState>(
          listener: (context, state) {
            if (state is UploadImageSuccess) {
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("تم رفع الصورة ✅".tr())),
              );
            }

            if (state is UploadImageError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// 🖼️ preview
                  if (cubit.selectedImage != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        cubit.selectedImage!,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),

                  const SizedBox(height: 12),

                  /* /// 🔄 loading
                  if (state is UploadImageLoading)
                    const CircularProgressIndicator(),*/
                ],
              ),
              actions: [
                /// ❌ cancel
                TextButton(
                  onPressed: () {
                    cubit.clear();
                    Navigator.pop(context);
                  },
                  child: Text("إلغاء".tr()),
                ),

                /// ✅ confirm upload
                ElevatedButton(
                  onPressed: state is UploadImageLoading
                      ? null
                      : () async {
                    await cubit.uploadImage();
                  },
                  child: Text("رفع".tr()),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UploadImageCubit, UploadImageState>(
      builder: (context, state) {

        /// ✅ مهم: watch مش read
        final cubit = context.watch<UploadImageCubit>();

        final imageFile = cubit.selectedImage;
        final imageUrl =
        state is UploadImageSuccess ? state.imageUrl : null;
        final isLoading = state is UploadImageLoading;

        return Container(
          padding: EdgeInsets.all(16.w),
          margin: EdgeInsets.only(top: 10.h),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              /// 🔹 TITLE
              Row(
                children: [
                  Icon(Icons.camera_alt, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    "صورة التحقق".tr(),
                    style: TextStyle(fontSize: 16.sp),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              /// ================= AVATAR =================
              GestureDetector(
                onTap: () async {
                  await cubit.pickFromCamera();

                  if (cubit.selectedImage != null) {
                    _showPreviewDialog(context);
                  }
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircleAvatar(
                      radius: 45.r,
                      backgroundImage: imageFile != null
                          ? FileImage(imageFile)
                          : null,
                      child: imageFile == null
                          ? Icon(Icons.camera_alt, size: 28.sp)
                          : null,
                    ),

                    /*/// 🔄 loading overlay
                    if (isLoading)
                      Container(
                        width: 90.r,
                        height: 90.r,
                        decoration: const BoxDecoration(
                          color: Colors.black26,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        ),
                      ),*/
                  ],
                ),
              ),

              SizedBox(height: 12.h),

              /// 🔁 CHANGE IMAGE
              TextButton(
                onPressed: () async {
                  await cubit.pickFromCamera();

                  if (cubit.selectedImage != null) {
                    _showPreviewDialog(context);
                  }
                },
                child: Text(
                  "تغيير الصورة".tr(),
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),

              /// ✅ SUCCESS STATE
              if (imageUrl != null) ...[
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle,
                        color: Colors.green, size: 18.sp),
                    SizedBox(width: 6.w),
                    Text(
                      "تم الرفع".tr(),
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}*/
