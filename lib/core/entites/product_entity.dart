import 'dart:typed_data';

import 'package:fruits_hub_dashboard/core/entites/review_entity.dart';

class ProductEntity {
  final String name;
  final String description;
  final num price;
  final String code;
  final Uint8List? fileBytes;
  final String? fileName;
  String? imageURL;
  final bool isFeatured;
  final int expDate;
  final bool isOrganic;
  final int numOfCalories;
  final double unitAmount;
  final int rattingCout;
  final int averageRatting;
  final String unitType;
  final List<ReviewEntity>? reviews;
  final String categoryName;
  final String? id;
  final int sellingCount;
  ProductEntity(
      {required this.name,
      required this.description,
      required this.price,
      required this.code,
      required this.fileBytes,
      required this.fileName,
      this.imageURL,
      required this.isFeatured,
      required this.expDate,
      this.isOrganic = false,
      required this.numOfCalories,
      required this.unitAmount,
      this.rattingCout = 0,
      this.averageRatting = 0,
      required this.unitType,
      this.reviews,
      required this.categoryName,
      this.sellingCount = 0,
      this.id});
}
