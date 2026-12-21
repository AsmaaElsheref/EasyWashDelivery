import 'dart:io';

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:app/features/auth/data/repos/auth_repo.dart';
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'upload_receipt_image_state.dart';

import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
class UploadOrderReceiptImageCubit extends Cubit<UploadOrderReceiptImageState> {
  final DeliveryProcessRepo repo;

  UploadOrderReceiptImageCubit(this.repo)
      : super(UploadOrderReceiptImageInitial());

  // final ImagePicker picker = ImagePicker();
  CameraController? controller;
  List<CameraDescription>? cameras;
  bool isCameraInitialized = false;
  List<File> selectedImages = [];
  List<String> uploadedUrls = [];
  Future<void> initCamera() async {
    try {
      if (controller != null && controller!.value.isInitialized) return;

      cameras = await availableCameras();

      controller = CameraController(
        cameras!.first,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await controller!.initialize();

      emit(UploadOrderReceiptCameraInitialized());
    } catch (e) {
      emit(UploadOrderReceiptImageError(e.toString()));
    }
  }
  /*Future<void> initCamera() async {

    if (controller != null &&
        controller!.value.isInitialized) {
      return;
    }

    cameras = await availableCameras();

    controller = CameraController(
      cameras!.first,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await controller!.initialize();

    isCameraInitialized = true;

    emit(UploadOrderReceiptCameraInitialized());
  }*/
  /*Future<void> initCamera() async {
    if (controller != null) return;

    cameras = await availableCameras();

    controller = CameraController(
      cameras!.first,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await controller!.initialize();

    isCameraInitialized = true;
    emit(UploadOrderReceiptImageInitial());
  }*/
  /*Future<void> initCamera() async {
    cameras = await availableCameras();

    controller = CameraController(
      cameras!.first,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await controller!.initialize();
    isCameraInitialized = true;

    emit(UploadOrderReceiptImageInitial());
  }*/
  Future<void> takePicture() async {
    if (controller == null || !controller!.value.isInitialized) return;

    final file = await controller!.takePicture();

    selectedImages.add(File(file.path));

    emit(
      UploadOrderReceiptImageCaptured(
        "تم التقاط الصورة بنجاح 📸".tr(),
      ),
    );

    emit(
      UploadOrderReceiptImagePicked(
        List.from(selectedImages),
      ),
    );
  }
  /*Future<void> takePicture() async {
    if (controller == null || !controller!.value.isInitialized) return;

    final file = await controller!.takePicture();

    selectedImages.add(File(file.path));

    emit(UploadOrderReceiptImagePicked(List.from(selectedImages)));
  }*/
  /*Future<void> takePicture() async {
    if (controller == null || !controller!.value.isInitialized) return;

    final file = await controller!.takePicture();

    selectedImages.add(File(file.path));

    emit(UploadOrderReceiptImagePicked(List.from(selectedImages)));
  }*/
  /// 📸 pick from camera (multiple times)
  /*Future<void> pickFromCamera() async {
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      selectedImages.add(File(picked.path));

      emit(UploadOrderReceiptImagePicked(
        List.from(selectedImages), // ✅ مهم
      ));
    }
  }*/
  /*Future<void> pickFromCamera() async {
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      selectedImages.add(File(picked.path));
      emit(UploadOrderReceiptImagePicked(File(picked.path)));
    }
  }*/
  /*void removeImage(int index) {
    selectedImages.removeAt(index);
    emit(UploadOrderReceiptImageInitial());
  }*/
  /* Future<void> pickFromCamera() async {
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      final file = File(picked.path);
      selectedImages.add(file);

      emit(UploadOrderReceiptImagePicked(List.from(selectedImages)));
    }
  }*/

  /// 🗑 remove image (optional)
  void removeImage(int index) {
    selectedImages.removeAt(index);
    emit(UploadOrderReceiptImagePicked(List.from(selectedImages)));
  }
  @override
  Future<void> close() {
    controller?.dispose();
    return super.close();
  }
  /// 📤 upload all
  Future<void> uploadImages() async {
    if (selectedImages.isEmpty) {
      emit(UploadOrderReceiptImageError("No images selected"));
      return;
    }

    emit(UploadOrderReceiptImageLoading());

    List<String> urls = [];

    for (final image in selectedImages) {
      final result = await repo.uploadReceiptImage(image: image);

      final success = result.fold(
            (failure) {
          emit(UploadOrderReceiptImageError(failure.errorMessage));
          return false;
        },
            (url) {
          urls.add(url);
          return true;
        },
      );

      if (!success) return; // ⛔ stop on error
    }
    clearImages();
    emit(UploadOrderReceiptImagesSuccess(urls));
  }
  void clearImages() {
    selectedImages.clear();
    emit(UploadOrderReceiptImageInitial());
  }
/* Future<void> uploadImages() async {
    if (selectedImages.isEmpty) {
      emit(UploadOrderReceiptImageError("No images selected"));
      return;
    }

    emit(UploadOrderReceiptImageLoading());

    List<String> urls = [];

    for (var image in selectedImages) {
      final result = await repo.uploadReceiptImage(image: image);

      result.fold(
            (failure) {
          emit(UploadOrderReceiptImageError(failure.errorMessage));
          return;
        },
            (url) => urls.add(url),
      );
    }

    emit(UploadOrderReceiptImagesSuccess(urls));
  }*/

/*Future<void> uploadImages() async {
    if (selectedImages.isEmpty) {
      emit(UploadOrderReceiptImageError("لم يتم اختيار صور"));
      return;
    }

    emit(UploadOrderReceiptImageLoading());

    List<String> urls = [];

    for (final image in selectedImages) {
      final result = await repo.uploadDeliveryImage(image: image);

      result.fold(
            (failure) {
          emit(UploadOrderReceiptImageError(failure.errorMessage));
          return;
        },
            (url) => urls.add(url),
      );
    }

    uploadedUrls = urls;

    emit(UploadOrderReceiptImageSuccess(urls));
  }*/
}
/*class UploadOrderReceiptImageCubit extends Cubit<UploadOrderReceiptImageState> {
  final DeliveryProcessRepo repo;

  UploadOrderReceiptImageCubit(this.repo) : super(UploadOrderReceiptImageInitial());

  final ImagePicker picker = ImagePicker();

  File? selectedImage;
  String? uploadedUrl;

  /// 📸 pick camera
  /*Future<void> pickFromCamera() async {
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      selectedFile = File(picked.path);
      emit(UploadImageFileSelected(selectedFile!));
    }
  }*/
  Future<void> pickFromCamera() async {
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      selectedImage = File(picked.path);
      emit(UploadOrderReceiptImagePicked(selectedImage!));
    }
  }

  /// 📤 upload
  Future<void> uploadOrderReceiptImage() async {
    if (selectedImage == null) {
      emit(UploadOrderReceiptImageError("No image selected"));
      return;
    }

    emit(UploadOrderReceiptImageLoading());

    final result = await repo.uploadReceiptImage(image: selectedImage!);

    result.fold(
          (failure) => emit(UploadOrderReceiptImageError(failure.errorMessage)),
          (url) {
            uploadedUrl = url;
        emit(UploadOrderReceiptImageSuccess(url));
      },
    );
  }
}*/

