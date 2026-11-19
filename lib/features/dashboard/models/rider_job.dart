class RiderJob {
  const RiderJob({
    required this.id,
    required this.pickupName,
    required this.pickupAddress,
    required this.dropoffName,
    required this.dropoffAddress,
    required this.amount,
    required this.bonus,
    this.isPaymentProtected = true,
    this.status = 'available',
  });

  final String id;
  final String pickupName;
  final String pickupAddress;
  final String dropoffName;
  final String dropoffAddress;
  final String amount;
  final String bonus;
  final bool isPaymentProtected;
  final String status;

  RiderJob copyWith({
    String? id,
    String? pickupName,
    String? pickupAddress,
    String? dropoffName,
    String? dropoffAddress,
    String? amount,
    String? bonus,
    bool? isPaymentProtected,
    String? status,
  }) {
    return RiderJob(
      id: id ?? this.id,
      pickupName: pickupName ?? this.pickupName,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      dropoffName: dropoffName ?? this.dropoffName,
      dropoffAddress: dropoffAddress ?? this.dropoffAddress,
      amount: amount ?? this.amount,
      bonus: bonus ?? this.bonus,
      isPaymentProtected: isPaymentProtected ?? this.isPaymentProtected,
      status: status ?? this.status,
    );
  }
}
