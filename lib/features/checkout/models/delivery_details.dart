import 'package:flutter/foundation.dart';

@immutable
class DeliveryDetails {
  const DeliveryDetails({
    required this.address,
    required this.deliveryTimeSlot,
    this.lat,
    this.lng,
    this.deliveryNote,
    this.escrowActive = true,
  });

  final String address;
  final DeliveryTimeSlot deliveryTimeSlot;
  final double? lat;
  final double? lng;
  final String? deliveryNote;
  final bool escrowActive;

  DeliveryDetails copyWith({
    String? address,
    DeliveryTimeSlot? deliveryTimeSlot,
    double? lat,
    double? lng,
    String? deliveryNote,
    bool? escrowActive,
  }) => DeliveryDetails(
    address: address ?? this.address,
    deliveryTimeSlot: deliveryTimeSlot ?? this.deliveryTimeSlot,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    deliveryNote: deliveryNote ?? this.deliveryNote,
    escrowActive: escrowActive ?? this.escrowActive,
  );
}

enum DeliveryTimeSlot {
  asap('ASAP (1-2 hrs)'),
  today12to2('Today 12-2 PM'),
  today4to6('Today 4-6 PM'),
  tomorrowMorning('Tomorrow Morning')
  ;

  const DeliveryTimeSlot(this.label);
  final String label;
}
