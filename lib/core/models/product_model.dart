import 'dart:typed_data';

import 'package:fruits_hub_dashboard/core/helper_functions/get_avg_ratting.dart';
import 'package:fruits_hub_dashboard/core/models/review_model.dart';
import 'package:uuid/uuid.dart';

import '../entites/product_entity.dart';

class ProductModel {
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
  final List<ReviewModel> reviews;
  final int sellingCount;
  final String categoryName;
  final String id;
  ProductModel({
    required this.name,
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
    required this.reviews,
    this.sellingCount = 0,
    required this.categoryName,
    required this.id,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final reviewsRaw = json['reviews'];

    final List<ReviewModel> reviewsList = (reviewsRaw is List)
        ? reviewsRaw
            .map((e) => ReviewModel.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : <ReviewModel>[];

    final int avg = getAvgRatting(reviewsList);

    return ProductModel(
        name: json['name'],
        description: json['description'],
        price: json['price'],
        code: json['code'],
        imageURL: json['imageURL'],
        fileBytes: json['fileBytes'],
        fileName: json['fileName'],
        isFeatured: json['isFeatured'],
        expDate: json['expDate'],
        isOrganic: json['isOrganic'],
        numOfCalories: json['numOfCalories'],
        unitAmount: json['unitAmount'],
        rattingCout: json['rattingCout'],
        averageRatting: avg,
        unitType: json['unitType'],
        reviews: reviewsList,
        sellingCount: json['sellingCount'],
        categoryName: json['categoryName'],
        id: json['id']);
  }
  factory ProductModel.fromEntity(ProductEntity entity) => ProductModel(
        name: entity.name,
        description: entity.description,
        price: entity.price,
        code: entity.code,
        fileBytes: entity.fileBytes,
        fileName: entity.fileName,
        isFeatured: entity.isFeatured,
        imageURL: entity.imageURL,
        expDate: entity.expDate,
        isOrganic: entity.isOrganic,
        numOfCalories: entity.numOfCalories,
        unitAmount: entity.unitAmount,
        rattingCout: entity.rattingCout,
        averageRatting: entity.averageRatting,
        unitType: entity.unitType,
        reviews: entity.reviews!.map((e) => ReviewModel.fromEntity(e)).toList(),
        categoryName: entity.categoryName,
        id: entity.id ?? const Uuid().v4(),
      );

  toJson() => {
        'name': name,
        'description': description,
        'price': price,
        'code': code,
        'imageURL': imageURL,
        'isFeatured': isFeatured,
        'expDate': expDate,
        'isOrganic': isOrganic,
        'numOfCalories': numOfCalories,
        'unitAmount': unitAmount,
        'rattingCout': rattingCout,
        'averageRatting': averageRatting,
        'unitType': unitType,
        'reviews': reviews.map((e) => e.toJson()).toList(),
        'sellingCount': sellingCount,
        'categoryName': categoryName,
        'id': id,
      };

  ProductEntity toEntity() => ProductEntity(
        name: name,
        description: description,
        price: price,
        code: code,
        fileBytes: fileBytes,
        fileName: fileName,
        isFeatured: isFeatured,
        expDate: expDate,
        isOrganic: isOrganic,
        numOfCalories: numOfCalories,
        unitAmount: unitAmount,
        rattingCout: rattingCout,
        averageRatting: averageRatting,
        imageURL: imageURL,
        unitType: unitType,
        reviews: reviews.map((e) => e.toEntity()).toList(),
        categoryName: categoryName,
        id: id,
      );
}
