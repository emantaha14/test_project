import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

class AllCollegesModel extends BaseResponse {
  bool success;
  List<College> colleges;

  AllCollegesModel({
    required this.success,
    required this.colleges, required super.error,
  });

  factory AllCollegesModel.fromJson(Map<String, dynamic> json) => AllCollegesModel(
    success: json["success"],
    error: json["error"]??'',
    colleges: List<College>.from(json["colleges"].map((x) => College.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "colleges": List<dynamic>.from(colleges.map((x) => x.toJson())),
    "error": error??''
  };
}

class College {
  String id;
  String name;
  String imageUrl;
  String location;
  List<Faculty> faculties;

  College({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.location,
    required this.faculties,
  });

  factory College.fromJson(Map<String, dynamic> json) => College(
    id: json["id"],
    name: json["name"],
    imageUrl: json["imageUrl"],
    location: json["location"],
    faculties: List<Faculty>.from(json["faculties"].map((x) => Faculty.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "imageUrl": imageUrl,
    "location": location,
    "faculties": List<dynamic>.from(faculties.map((x) => x.toJson())),
  };
}

class Faculty {
  String id;
  String name;

  Faculty({
    required this.id,
    required this.name,
  });

  factory Faculty.fromJson(Map<String, dynamic> json) => Faculty(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}
