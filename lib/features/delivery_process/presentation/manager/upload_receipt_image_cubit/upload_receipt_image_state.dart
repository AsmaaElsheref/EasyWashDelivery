import 'dart:io';
import 'dart:io';

abstract class UploadOrderReceiptImageState {}

class UploadOrderReceiptImageInitial extends UploadOrderReceiptImageState {}
class UploadOrderReceiptImagePicked extends UploadOrderReceiptImageState {
  final List<File> files;
  UploadOrderReceiptImagePicked(this.files);
}

class UploadOrderReceiptImagesSuccess extends UploadOrderReceiptImageState {
  final List<String> imageUrls;
  UploadOrderReceiptImagesSuccess(this.imageUrls);
}
class UploadOrderReceiptCameraInitialized
    extends UploadOrderReceiptImageState {}

class UploadOrderReceiptImageCaptured extends UploadOrderReceiptImageState {
  final String message;

  UploadOrderReceiptImageCaptured(this.message);
}
class UploadOrderReceiptShowPreview extends UploadOrderReceiptImageState {
  final List<File> files;
  UploadOrderReceiptShowPreview(this.files);
}
class UploadOrderReceiptImageLoading extends UploadOrderReceiptImageState {}



class UploadOrderReceiptImageError extends UploadOrderReceiptImageState {
  final String message;
  UploadOrderReceiptImageError(this.message);
}
/*
abstract class UploadOrderReceiptImageState {}

class UploadOrderReceiptImageInitial extends UploadOrderReceiptImageState {}

class UploadOrderReceiptImagePicked extends UploadOrderReceiptImageState {
  final File file;
  UploadOrderReceiptImagePicked(this.file);
}

class UploadOrderReceiptImageLoading extends UploadOrderReceiptImageState {}

class UploadOrderReceiptImageSuccess extends UploadOrderReceiptImageState {
  final String imageUrl;
  UploadOrderReceiptImageSuccess(this.imageUrl);
}

class UploadOrderReceiptImageError extends UploadOrderReceiptImageState {
  final String message;
  UploadOrderReceiptImageError(this.message);
}*/

