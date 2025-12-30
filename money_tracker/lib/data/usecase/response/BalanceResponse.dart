import 'dart:convert';

class BalanceResponse {
  final String status;
  final String message;
  final BalanceData data;

  BalanceResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory BalanceResponse.fromJson(String str) =>
      BalanceResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory BalanceResponse.fromMap(Map<String, dynamic> json) => BalanceResponse(
        status: json["status"],
        message: json["message"],
        data: BalanceData.fromMap(json["data"]),
      );

  Map<String, dynamic> toMap() => {
        "status": status,
        "message": message,
        "data": data.toMap(),
      };
}

class BalanceData {
  final double? balance;
  final double? totalIncome;
  final double? totalExpense;

  BalanceData({
    this.balance,
    this.totalIncome,
    this.totalExpense,
  });

  factory BalanceData.fromJson(String str) =>
      BalanceData.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory BalanceData.fromMap(Map<String, dynamic> json) => BalanceData(
        balance: json["balance"] != null
            ? (json["balance"] as num).toDouble()
            : null,
        totalIncome: json["total_income"] != null
            ? (json["total_income"] as num).toDouble()
            : null,
        totalExpense: json["total_expense"] != null
            ? (json["total_expense"] as num).toDouble()
            : null,
      );

  Map<String, dynamic> toMap() => {
        "balance": balance,
        "total_income": totalIncome,
        "total_expense": totalExpense,
      };
}
