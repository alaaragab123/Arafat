class DiscountSheetModel {
  final double amountFrom;
  final double amountTo;
  final String name;
  final double percentage;

  DiscountSheetModel({
    required this.amountFrom,
    required this.amountTo,
    required this.name,
    required this.percentage,
  });

  factory DiscountSheetModel.fromJson(Map<String, dynamic> json) {
    return DiscountSheetModel(
      amountFrom: json["amount from"]?.toDouble() ?? 0.0,
      amountTo: json["amount to"]?.toDouble() ?? 0.0,
      name: json["name"] ?? '',
      percentage: json["percentage"]?.toDouble() ?? 0.0,
    );
  }
}
