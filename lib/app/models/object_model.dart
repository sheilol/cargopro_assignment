import 'dart:convert';

class ApiObject {
  final String? id;
  String name;
  Map<String, dynamic>? data;

  ApiObject({this.id, required this.name, this.data});

  factory ApiObject.fromJson(Map<String, dynamic> json) => ApiObject(
        id: json['id']?.toString(),
        name: json['name']?.toString() ?? '',
        data: json['data'] is Map<String, dynamic>
            ? json['data'] as Map<String, dynamic>
            : json['data'] != null
                ? Map<String, dynamic>.from(json['data'])
                : null,
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'name': name,
        if (data != null) 'data': data,
      };

  static String prettyData(Map<String, dynamic>? map) {
    if (map == null || map.isEmpty) return '{}';
    return const JsonEncoder.withIndent('  ').convert(map);
  }
}
