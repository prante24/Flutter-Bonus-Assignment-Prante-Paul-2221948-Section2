class UserModel {
  final String name;
  final int age;

  UserModel({required this.name, required this.age});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
    };
  }
}