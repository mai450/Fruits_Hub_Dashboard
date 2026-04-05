import 'package:flutter/material.dart';

enum StatusEnum {
  pending('قيد الانتظار'),
  accepted('قبول الطلب'),
  processing('قيد التجهيز'),
  shipped('تم شحن الطلب'),
  outForDelivery('خرج للتوصيل'),
  delivered('تم التسليم'),
  cancelled('تم الالغاء');

  // هذه الخاصية (value) ستحمل النص العربي
  final String arabicName;

  const StatusEnum(this.arabicName);
}

final statusColors = {
  StatusEnum.pending: Colors.orange.shade400,
  StatusEnum.accepted: Colors.blue.shade400, // حالة جديدة
  StatusEnum.processing: Colors.amber.shade400,
  StatusEnum.shipped: Colors.purple.shade400, // حالة جديدة
  StatusEnum.outForDelivery: Colors.cyan.shade400, // حالة جديدة
  StatusEnum.delivered: Colors.green.shade400,
  StatusEnum.cancelled: Colors.red.shade400,
};
