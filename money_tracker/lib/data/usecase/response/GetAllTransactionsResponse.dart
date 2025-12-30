import 'dart:convert';

class GetAllTransactionsResponse {
  final String status;
  final String message;
  final List<TransactionData> data;

  GetAllTransactionsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetAllTransactionsResponse.fromJson(String str) =>
      GetAllTransactionsResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory GetAllTransactionsResponse.fromMap(Map<String, dynamic> json) =>
      GetAllTransactionsResponse(
        status: json["status"],
        message: json["message"],
        data: List<TransactionData>.from(
            json["data"].map((x) => TransactionData.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toMap())),
      };
}

class TransactionData {
  final int id;
  final String categoryName;
  final String categoryType;
  final double amount;
  final String transactionDate;
  final String? note;
  final String? image;
  final String? createdAt;
  final String? updatedAt;

  TransactionData({
    required this.id,
    required this.categoryName,
    required this.categoryType,
    required this.amount,
    required this.transactionDate,
    this.note,
    this.image,
    this.createdAt,
    this.updatedAt,
  });

  factory TransactionData.fromJson(String str) =>
      TransactionData.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory TransactionData.fromMap(Map<String, dynamic> json) => TransactionData(
        id: json["id"],
        categoryName: json["category_name"],
        categoryType: json["category_type"],
        amount: (json["amount"] as num).toDouble(),
        transactionDate: json["transaction_date"],
        note: json["note"],
        image: json["image"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "category_name": categoryName,
        "category_type": categoryType,
        "amount": amount,
        "transaction_date": transactionDate,
        "note": note,
        "image": image,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
