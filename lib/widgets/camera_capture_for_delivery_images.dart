import 'dart:io';
import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../features/delivery_process/presentation/manager/upload_delivery_image_cubit/upload_delivery_image_cubit.dart';
import '../features/delivery_process/presentation/manager/upload_delivery_image_cubit/upload_delivery_image_state.dart';

class CameraCaptureForDeliveryImagesScreen extends StatefulWidget {
  final UploadOrderDeliveryImageCubit cubit;

  const CameraCaptureForDeliveryImagesScreen({super.key, required this.cubit});

  @override
  State<CameraCaptureForDeliveryImagesScreen> createState() =>
      _CameraCaptureForDeliveryImagesScreenState();
}

class _CameraCaptureForDeliveryImagesScreenState
    extends State<CameraCaptureForDeliveryImagesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<UploadOrderDeliveryImageCubit>().initCamera();
    /*WidgetsBinding.instance.addPostFrameCallback((_) {

    });*/
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<
      UploadOrderDeliveryImageCubit,
      UploadOrderDeliveryImageState
    >(
      listener: (context, state) {
        if (state is UploadOrderDeliveryImageCaptured) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("تم التقاط الصورة بنجاح 📸".tr())),
          );
        }
        if (state is UploadOrderDeliveryImagesSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Uploaded successfully")),
          );

          Navigator.pop(context);
        }

        if (state is UploadOrderDeliveryImageError) {
          _showError(context, state.message);
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            BlocBuilder<
              UploadOrderDeliveryImageCubit,
              UploadOrderDeliveryImageState
            >(
              builder: (context, state) {
                final cubit = context.read<UploadOrderDeliveryImageCubit>();

                if (state is UploadOrderDeliveryCameraInitialized ||
                    cubit.controller?.value.isInitialized == true) {
                  return CameraPreview(cubit.controller!);
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
            // CameraPreview(widget.cubit.controller!),
            /// زرار تصوير
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    /// 📷 Camera Button
                    FloatingActionButton(
                      heroTag: "camera",
                      onPressed: () async {
                        await widget.cubit.takePicture();
                      },
                      child: const Icon(Icons.camera),
                    ),
                    const SizedBox(width: 15),

                    /// 🖼 Gallery Button (ONLY IF IMAGES EXIST)
                    Expanded(
                      child: BlocBuilder<
                        UploadOrderDeliveryImageCubit,
                        UploadOrderDeliveryImageState
                      >(
                        builder: (context, state) {
                          final images =
                              state is UploadOrderDeliveryImagePicked
                                  ? state.files
                                  : widget.cubit.selectedImages;
                          final isUploading =
                              state is UploadOrderDeliveryImageLoading;

                          if (images.isEmpty) return const SizedBox();

                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: _CapturedImagesStrip(images: images),
                              ),
                              const SizedBox(width: 12),
                              FloatingActionButton(
                                heroTag: "confirm_delivery_images",
                                backgroundColor: Colors.green,
                                onPressed:
                                    isUploading
                                        ? null
                                        : () {
                                          context
                                              .read<
                                                UploadOrderDeliveryImageCubit
                                              >()
                                              .uploadImages();
                                        },
                                child:
                                    isUploading
                                        ? const SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                            color: Colors.white,
                                          ),
                                        )
                                        : const Icon(Icons.check),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    /*if (widget.cubit.selectedImages.isNotEmpty)
                        FloatingActionButton(
                          heroTag: "gallery",
                          backgroundColor: Colors.blueGrey,
                          onPressed: () {
                            _showImagesDialog(context, widget.cubit.selectedImages);
                          },
                          child: const Icon(Icons.photo_library),
                        ),*/
                  ],

                  /*FloatingActionButton(
                        heroTag: "gallery",
                        backgroundColor: Colors.blueGrey,
                        onPressed: () {
                          final images = widget.cubit.selectedImages;

                          if (images.isNotEmpty) {
                            _showImagesDialog(context, images);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("No images captured yet")),
                            );
                          }
                        },
                        child: const Icon(Icons.photo_library),
                      ),*/
                ),
              ),
            ),
          ],
        ),

        /*widget.cubit.isCameraInitialized
              ? */
        /*Stack(
            children: [

              BlocBuilder<UploadOrderReceiptImageCubit,
                  UploadOrderReceiptImageState>(
                builder: (context, state) {
                  final cubit =
                  context.read<UploadOrderReceiptImageCubit>();

                  if (cubit.controller == null ||
                      !cubit.controller!.value.isInitialized) {

                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  return CameraPreview(cubit.controller!);
                },
              ),
              // CameraPreview(widget.cubit.controller!),
              /// زرار تصوير
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// 📷 Camera Button
                      FloatingActionButton(
                        heroTag: "camera",
                        onPressed: () async {
                          await widget.cubit.takePicture();
                        },
                        child: const Icon(Icons.camera),
                      ),
                      const SizedBox(width: 15),
                      /// 🖼 Gallery Button (ONLY IF IMAGES EXIST)
                      if (widget.cubit.selectedImages.isNotEmpty)
                        FloatingActionButton(
                          heroTag: "gallery",
                          backgroundColor: Colors.blueGrey,
                          onPressed: () {
                            _showImagesDialog(context, widget.cubit.selectedImages);
                          },
                          child: const Icon(Icons.photo_library),
                        ),
                    ],
                      /*FloatingActionButton(
                        heroTag: "gallery",
                        backgroundColor: Colors.blueGrey,
                        onPressed: () {
                          final images = widget.cubit.selectedImages;

                          if (images.isNotEmpty) {
                            _showImagesDialog(context, images);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("No images captured yet")),
                            );
                          }
                        },
                        child: const Icon(Icons.photo_library),
                      ),*/

                  ),
                ),
              )
              /*Align(
            alignment: Alignment.bottomRight,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingActionButton(
                  heroTag: "gallery",
                  onPressed: () {
                    _showImagesDialog(context, widget.cubit.selectedImages);
                  },
                  child: const Icon(Icons.photo_library),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: "camera",
                  onPressed: () async {
                    await widget.cubit.takePicture();
                  },
                  child: const Icon(Icons.camera),
                ),
              ],
            ),
          )*/
              /*Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: FloatingActionButton(
                onPressed: () async {
                  await widget.cubit.takePicture();
                },
                child: const Icon(Icons.camera),
              ),
            ),
          ),*/
            ],
          )*/
        //  : const Center(child: CircularProgressIndicator()),
      ),
    );
    /*body: widget.cubit.isCameraInitialized
              ? Stack(
            children: [
              CameraPreview(widget.cubit.controller!),

              /// زرار تصوير
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      /// 📷 Camera Button
                      FloatingActionButton(
                        heroTag: "camera",
                        onPressed: () async {
                          await widget.cubit.takePicture();
                        },
                        child: const Icon(Icons.camera),
                      ),

                      const SizedBox(width: 15),

                      /// 🖼 Gallery Button
                      FloatingActionButton(
                        heroTag: "gallery",
                        backgroundColor: Colors.blueGrey,
                        onPressed: () {
                          final images = widget.cubit.selectedImages;

                          if (images.isNotEmpty) {
                            _showImagesDialog(context, images);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("No images captured yet")),
                            );
                          }
                        },
                        child: const Icon(Icons.photo_library),
                      ),
                    ],
                  ),
                ),
              )
              /*Align(
            alignment: Alignment.bottomRight,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingActionButton(
                  heroTag: "gallery",
                  onPressed: () {
                    _showImagesDialog(context, widget.cubit.selectedImages);
                  },
                  child: const Icon(Icons.photo_library),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: "camera",
                  onPressed: () async {
                    await widget.cubit.takePicture();
                  },
                  child: const Icon(Icons.camera),
                ),
              ],
            ),
          )*/
              /*Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: FloatingActionButton(
                onPressed: () async {
                  await widget.cubit.takePicture();
                },
                child: const Icon(Icons.camera),
              ),
            ),
          ),*/
            ],
          )
              : const Center(child: CircularProgressIndicator()),
        ));*/
  }

  void _showImagesDialog(BuildContext context, List<File> images) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Title
                const Text(
                  "Captured Images",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                /// GRID
                Flexible(
                  child: GridView.builder(
                    shrinkWrap: true,
                    itemCount: images.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 1,
                        ),
                    itemBuilder: (context, index) {
                      return Stack(
                        children: [
                          /// IMAGE CARD
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 6,
                                  color: Colors.black.withOpacity(0.1),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                images[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            ),
                          ),

                          /// DELETE BUTTON
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () {
                                context
                                    .read<UploadOrderDeliveryImageCubit>()
                                    .removeImage(index);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                const SizedBox(height: 15),

                /// UPLOAD BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      context
                          .read<UploadOrderDeliveryImageCubit>()
                          .uploadImages();

                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.cloud_upload),
                    label: const Text("Upload All"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}

class _CapturedImagesStrip extends StatelessWidget {
  final List<File> images;

  const _CapturedImagesStrip({required this.images});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 70,
            height: 70,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(images[index], fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: () {
                      context.read<UploadOrderDeliveryImageCubit>().removeImage(
                        index,
                      );
                    },
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/*@override
  void initState() {
    context.read<UploadOrderReceiptImageCubit>().initCamera();
    // TODO: implement initState
    super.initState();
  }*/
/*@override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.cubit.isCameraInitialized
          ? Stack(
        children: [
          CameraPreview(widget.cubit.controller!),

          /// زرار تصوير
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: FloatingActionButton(
                onPressed: () async {
                  await widget.cubit.takePicture();
                },
                child: const Icon(Icons.camera),
              ),
            ),
          ),
        ],
      )
          : const Center(child: CircularProgressIndicator()),
    );
  }*/
/* @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.cubit.isCameraInitialized
          ? Stack(
        children: [
          CameraPreview(widget.cubit.controller!),

          /// زرار تصوير
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: FloatingActionButton(
                onPressed: () async {
                  await widget.cubit.takePicture();
                },
                child: const Icon(Icons.camera),
              ),
            ),
          ),
        ],
      )
          : const Center(child: CircularProgressIndicator()),
    );
  }*/
