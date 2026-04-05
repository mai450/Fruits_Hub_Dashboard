import 'package:fruits_hub_dashboard/core/models/review_model.dart';

int getAvgRatting(List<ReviewModel> reviews) {
  if (reviews.isEmpty) {
    return 0;
  }
  var totalRatting = 0.0;
  for (var review in reviews) {
    totalRatting += review.ratting;
  }
  return (totalRatting / reviews.length).round();
}
