import 'dart:io';
import 'dart:io';


abstract class UploadOrderDeliveryImageState {}

class UploadOrderDeliveryImageInitial extends UploadOrderDeliveryImageState {}
class UploadOrderDeliveryImagePicked extends UploadOrderDeliveryImageState {
  final List<File> files;
  UploadOrderDeliveryImagePicked(this.files);
}
/*class UploadOrderDeliveryImagePicked extends UploadOrderDeliveryImageState {
  final List<File> files;
  UploadOrderDeliveryImagePicked(this.files);
}*/
class UploadOrderDeliveryShowPreview extends UploadOrderDeliveryImageState {
  final List<File> files;
  UploadOrderDeliveryShowPreview(this.files);
}
class UploadOrderDeliveryImagesSuccess extends UploadOrderDeliveryImageState {
  final List<String> imageUrls;
  UploadOrderDeliveryImagesSuccess(this.imageUrls);
}
class UploadOrderDeliveryCameraInitialized
    extends UploadOrderDeliveryImageState {}
class UploadOrderDeliveryImageCaptured extends UploadOrderDeliveryImageState {
  final String message;

  UploadOrderDeliveryImageCaptured(this.message);
}
/*class UploadOrderDeliveryImageSuccess extends UploadOrderDeliveryImageState {
  final List<String> imageUrls;
  UploadOrderDeliveryImageSuccess(this.imageUrls);
}*/
class UploadOrderDeliveryImageLoading extends UploadOrderDeliveryImageState {}



class UploadOrderDeliveryImageError extends UploadOrderDeliveryImageState {
  final String message;
  UploadOrderDeliveryImageError(this.message);
}
/*
abstract class UploadOrderDeliveryImageState {}

class UploadOrderDeliveryImageInitial extends UploadOrderDeliveryImageState {}

class UploadOrderDeliveryImagePicked extends UploadOrderDeliveryImageState {
  final File file;
  UploadOrderDeliveryImagePicked(this.file);
}

class UploadOrderDeliveryImageLoading extends UploadOrderDeliveryImageState {}

class UploadOrderDeliveryImageSuccess extends UploadOrderDeliveryImageState {
  final String imageUrl;
  UploadOrderDeliveryImageSuccess(this.imageUrl);
}

class UploadOrderDeliveryImageError extends UploadOrderDeliveryImageState {
  final String message;
  UploadOrderDeliveryImageError(this.message);
}

*/