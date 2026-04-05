import 'package:fruits_hub_dashboard/core/entites/review_entity.dart';

class ReviewModel {
  final String image;
  final String name;
  final String reviewDesc;
  final num ratting;
  final String date;

  ReviewModel({
    required this.image,
    required this.name,
    required this.reviewDesc,
    required this.ratting,
    required this.date,
  });

  factory ReviewModel.fromEntity(ReviewEntity entity) {
    return ReviewModel(
        image: entity.image,
        name: entity.name,
        reviewDesc: entity.reviewDesc,
        ratting: entity.ratting,
        date: entity.date);
  }

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      image: json['image'],
      name: json['name'],
      reviewDesc: json['reviewDesc'],
      ratting: json['ratting'],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'name': name,
      'reviewDesc': reviewDesc,
      'ratting': ratting,
      'date': date,
    };
  }

  ReviewEntity toEntity() {
    return ReviewEntity(
      image: image,
      name: name,
      reviewDesc: reviewDesc,
      ratting: ratting,
      date: date,
    );
  }
}
