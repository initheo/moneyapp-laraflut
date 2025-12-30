import 'dart:convert';

class GetAllCategoryResponse {
  final String status;
  final String message;
  final List<Datum> data;

  GetAllCategoryResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetAllCategoryResponse.fromJson(String str) =>
      GetAllCategoryResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory GetAllCategoryResponse.fromMap(Map<String, dynamic> json) =>
      GetAllCategoryResponse(
        status: json["status"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toMap())),
  };
}

class Datum {
  final int id;
  final String name;
  final String type;

  Datum({required this.id, required this.name, required this.type});

  factory Datum.fromJson(String str) => Datum.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Datum.fromMap(Map<String, dynamic> json) =>
      Datum(id: json["id"], name: json["name"], type: json["type"]);

  Map<String, dynamic> toMap() => {"id": id, "name": name, "type": type};
}
