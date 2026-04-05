import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/helper_functions/pick_image.dart';
import '../../../../../core/utils/app_text_styles.dart';

class ImagePickerContainer extends StatefulWidget {
  const ImagePickerContainer({super.key, required this.onFileChanged});

  final void Function(Uint8List?, String?) onFileChanged;
  @override
  State<ImagePickerContainer> createState() => _ImagePickerContainerState();
}

class _ImagePickerContainerState extends State<ImagePickerContainer> {
  bool isLoading = false;
  Uint8List? fileBytes;
  String? fileName;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: GestureDetector(
        onTap: () async {
          isLoading = true;
          setState(() {});
          final (bytes, name) = await pickImage();
          if (bytes != null && name != null) {
            fileBytes = bytes;
            fileName = name;

            widget.onFileChanged(fileBytes!, fileName!);
          }
          isLoading = false;
          setState(() {});
        },
        child: DottedBorder(
          color: Colors.grey,
          strokeWidth: 2,
          dashPattern: [6, 3], // 6 طول الخط، 3 المسافة
          borderType: BorderType.RRect,
          radius: const Radius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            // height: 150,
            width: double.infinity,
            child: fileBytes != null && fileName != null
                ? Column(
                    children: [
                      Image.memory(fileBytes!),
                      const SizedBox(height: 10),
                      Text(
                        fileName ?? '',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            fileBytes = null;
                            fileName = null;
                          });
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: Colors.grey),
                          ),
                        ),
                        child: Text('حذف الصورة',
                            style: TextStyles.regular13
                                .copyWith(color: Colors.black)),
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_a_photo,
                        color: Colors.grey,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'اضافة صورة',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
