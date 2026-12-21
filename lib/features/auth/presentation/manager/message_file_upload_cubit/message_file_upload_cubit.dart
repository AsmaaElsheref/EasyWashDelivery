import 'dart:io';

import 'package:app/features/auth/data/repos/auth_repo.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import 'message_file_upload_state.dart';

class UploadImageCubit extends Cubit<UploadImageState> {
  UploadImageCubit(this.repo) : super(UploadImageInitial());

  final AuthRepo repo;
  File? selectedImage;
  String? uploadedUrl;

  final picker = ImagePicker();

  /// Android may destroy MainActivity while the camera is open.
  /// Call this on startup and when the app returns to foreground.
  Future<bool> recoverLostData() async {
    if (!Platform.isAndroid || isClosed) return false;

    final response = await picker.retrieveLostData();
    if (response.isEmpty) return false;

    if (response.exception != null) {
      await _safeEmit(
        UploadImageError(response.exception!.code),
      );
      return false;
    }

    final files = response.files;
    if (files == null || files.isEmpty) return false;

    selectedImage = File(files.first.path);
    uploadedUrl = null;
    await _safeEmit(UploadImagePicked(selectedImage!));
    return true;
  }

  Future<void> pickFromCamera() async {
    try {
      final permission = await Permission.camera.request();
      if (!permission.isGranted) {
        await _safeEmit(
          UploadImageError('Camera permission is required'),
        );
        return;
      }

      final picked = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 70,
        maxWidth: 1024,
        maxHeight: 1024,
      );

      if (picked == null) return;

      selectedImage = File(picked.path);
      uploadedUrl = null;
      await _safeEmit(UploadImagePicked(selectedImage!));
    } catch (e) {
      await _safeEmit(UploadImageError(e.toString()));
    }
  }

  Future<void> pickAndUploadFromCamera() async {
    await pickFromCamera();
    if (selectedImage != null && uploadedUrl == null && !isClosed) {
      await uploadImage();
    }
  }

  Future<void> uploadImage() async {
    if (selectedImage == null) {
      await _safeEmit(UploadImageError('No image selected'));
      return;
    }

    await _safeEmit(UploadImageLoading());

    final result = await repo.uploadImage(image: selectedImage!);

    if (isClosed) return;

    result.fold(
      (failure) => _safeEmit(UploadImageError(failure.errorMessage)),
      (url) {
        uploadedUrl = url;
        _safeEmit(UploadImageSuccess(url));
      },
    );
  }

  void clear() {
    selectedImage = null;
    uploadedUrl = null;
    emit(UploadImageInitial());
  }

  Future<void> _waitUntilResumed() async {
    final binding = WidgetsBinding.instance;
    while (binding.lifecycleState != AppLifecycleState.resumed) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (isClosed) return;
    }
    // Give the surface time to become drawable after resume.
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }

  Future<void> _safeEmit(UploadImageState state) async {
    if (isClosed) return;
    await _waitUntilResumed();
    if (!isClosed) emit(state);
  }
}
