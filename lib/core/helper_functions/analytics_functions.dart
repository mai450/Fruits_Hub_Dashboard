import 'package:fl_chart/fl_chart.dart';
import 'package:fruits_hub_dashboard/core/entites/product_entity.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_entity.dart';

List<FlSpot> mapOrdersToMonthlySales(List<OrderEntity> orders) {
  final Map<int, double> monthlySales = {};

  for (var order in orders) {
    final monthIndex = order.createdAt.month - 1; // 0 → 11
    if (order.status.arabicName == 'تم التسليم') {
      monthlySales[monthIndex] = (monthlySales[monthIndex] ?? 0) + order.price;
    }
  }

  return List.generate(12, (index) {
    return FlSpot(
      index.toDouble(),
      monthlySales[index] ?? 0,
    );
  });
}

Map<String, int> getFruitsSales(List<OrderEntity> orders) {
  final Map<String, int> sales = {};

  for (final order in orders) {
    for (final product in order.products) {
      final name = product.name;
      final quantity = product.quantity;

      sales[name] = (sales[name] ?? 0) + quantity;
    }
  }

  return sales;
}

Map<String, int> countProductsByCategory(List<ProductEntity> products) {
  final Map<String, int> result = {};

  for (final product in products) {
    final category = product.categoryName;

    result[category] = (result[category] ?? 0) + 1;
  }

  return result;
}

Map<String, double> calculatePercentages(Map<String, int> data) {
  final total = data.values.fold<int>(0, (a, b) => a + b);

  return data.map((key, value) {
    return MapEntry(
      key,
      total == 0 ? 0 : (value / total) * 100,
    );
  });
}

List<MapEntry<String, int>> getTopFruits(
  Map<String, int> sales, {
  int limit = 6,
}) {
  final sorted = sales.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  return sorted.take(limit).toList();
}
