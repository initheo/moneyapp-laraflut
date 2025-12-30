// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Transaction {
  final int? id;
  final int? categoryId;
  final String? categoryName;
  final String? categoryType;
  final String description;
  final double amount;
  final String date;
  final String? image;

  Transaction({
    this.id,
    this.categoryId,
    this.categoryName,
    this.categoryType,
    required this.description,
    required this.amount,
    required this.date,
    this.image,
  });

  /// Getter for type (income/expense) based on categoryType
  String get type => categoryType ?? 'expense';

  /// Getter for category name
  String get category => categoryName ?? '';

  Transaction copyWith({
    int? id,
    int? categoryId,
    String? categoryName,
    String? categoryType,
    String? description,
    double? amount,
    String? date,
    String? image,
  }) {
    return Transaction(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      categoryType: categoryType ?? this.categoryType,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      image: image ?? this.image,
    );
  }

  /// Convert to map for local DB (backward compatibility)
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'category_id': categoryId,
      'type': categoryType,
      'category': categoryName,
      'description': description,
      'amount': amount,
      'date': date,
      'image': image,
    };
  }

  /// Convert to map for API request
  Map<String, dynamic> toApiMap() {
    return <String, dynamic>{
      'category_id': categoryId,
      'amount': amount,
      'transaction_date': date,
      'note': description,
    };
  }

  /// Create from local DB map (backward compatibility)
  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] != null ? map['id'] as int : null,
      categoryId: map['category_id'] != null ? map['category_id'] as int : null,
      categoryName: map['category'] as String?,
      categoryType: map['type'] as String?,
      description: (map['description'] ?? map['note'] ?? '') as String,
      amount: (map['amount'] as num).toDouble(),
      date: (map['date'] ?? map['transaction_date'] ?? '') as String,
      image: map['image'] as String?,
    );
  }

  /// Create from API response
  factory Transaction.fromApiMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] as int,
      categoryId: map['category_id'] as int?,
      categoryName: map['category_name'] as String?,
      categoryType: map['category_type'] as String?,
      description: (map['note'] ?? '') as String,
      amount: (map['amount'] as num).toDouble(),
      date: map['transaction_date'] as String,
      image: map['image'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory Transaction.fromJson(String source) =>
      Transaction.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Transaction(id: $id, categoryId: $categoryId, categoryName: $categoryName, categoryType: $categoryType, description: $description, amount: $amount, date: $date, image: $image)';
  }

  @override
  bool operator ==(covariant Transaction other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.categoryId == categoryId &&
        other.categoryName == categoryName &&
        other.categoryType == categoryType &&
        other.description == description &&
        other.amount == amount &&
        other.date == date &&
        other.image == image;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        categoryId.hashCode ^
        categoryName.hashCode ^
        categoryType.hashCode ^
        description.hashCode ^
        amount.hashCode ^
        date.hashCode ^
        image.hashCode;
  }
}
