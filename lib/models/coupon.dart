class Coupon {
  final String code;
  final String discountType; // 'percent' or 'fixed'
  final double discountValue;
  final double minimumOrderAmount;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;

  const Coupon({
    required this.code,
    required this.discountType,
    required this.discountValue,
    required this.minimumOrderAmount,
    required this.startDate,
    required this.endDate,
    this.isActive = true,
  });

  String? validate(double orderSubtotal) {
    final now = DateTime.now();
    if (!isActive) return 'This coupon is no longer active';
    if (now.isBefore(startDate)) return 'This coupon is not yet valid';
    if (now.isAfter(endDate)) return 'This coupon has expired';
    if (orderSubtotal < minimumOrderAmount) {
      return 'Minimum order amount is \$${minimumOrderAmount.toStringAsFixed(2)}';
    }
    return null;
  }

  double calculateDiscount(double orderSubtotal) {
    if (discountType == 'percent') {
      return orderSubtotal * discountValue / 100;
    }
    return discountValue;
  }
}
