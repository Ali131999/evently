class UserModel {
  String id;
  String name;
  String emile;

  UserModel({required this.id, required this.name, required this.emile});

  Map<String, dynamic> toJson() => {"id": id, "name": name, "emile": emile};

  UserModel.fromJson(Map<String, dynamic> json)
    : this(id: json["id"], emile: json["emile"], name: json["name"]);
}
