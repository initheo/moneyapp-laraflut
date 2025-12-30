import 'dart:convert';

class SingleTransactionResponse {
  final String status;
  final String message;
  final TransactionDetail? data;

  SingleTransactionResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory SingleTransactionResponse.fromJson(String str) =>
      SingleTransactionResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory SingleTransactionResponse.fromMap(Map<String, dynamic> json) =>
      SingleTransactionResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"] != null
            ? TransactionDetail.fromMap(json["data"])
            : null,
      );

  Map<String, dynamic> toMap() => {
        "status": status,
        "message": message,
        "data": data?.toMap(),
      };
}

class TransactionDetail {
  final int id;
  final String categoryName;
  final String categoryType;
  final double amount;
  final String transactionDate;
  final String? note;
  final String? image;
  final String? createdAt;
  final String? updatedAt;

  TransactionDetail({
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

  factory TransactionDetail.fromJson(String str) =>
      TransactionDetail.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory TransactionDetail.fromMap(Map<String, dynamic> json) =>
      TransactionDetail(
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
