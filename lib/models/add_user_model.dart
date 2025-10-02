class AddUserModel {
  String id;
  String name;
  int age;
  int phone;
  String email;
  String password;

  AddUserModel(
      {this.id = "",
        required this.name,
        required this.age,
        required this.phone,
        required this.email,
      required this.password});
  AddUserModel.fromJson(Map<String, dynamic> json)
      : this(
      name: json['name'],
      age: json['age'],
      phone: json['phone'],
      email: json['email'],
      password: json['password'],
      id: json['id']);

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "age": age,
      "phone": phone,
      "date": email,
      "password": password,
      "id": id,
    };
  }
}
