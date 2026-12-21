import 'dart:io';
import 'dart:io';


abstract class UploadImageState {}

class UploadImageInitial extends UploadImageState {}
class ImagePicked extends UploadImageState {}

class UploadImagePicked extends UploadImageState {
  final File file;
  UploadImagePicked(this.file);
}

class UploadImageLoading extends UploadImageState {}

class UploadImageSuccess extends UploadImageState {
  final String imageUrl;
  UploadImageSuccess(this.imageUrl);
}

class UploadImageError extends UploadImageState {
  final String message;
  UploadImageError(this.message);
}

