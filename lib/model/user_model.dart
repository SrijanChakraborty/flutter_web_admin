class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String password;
  final String role;
  final String? gender;
  final String? aadhaar;
  final String? pan;
  final String kycStatus; // 'APPROVED', 'PENDING', or 'NOT_SUBMITTED'
  bool isActive;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
    this.gender,
    this.aadhaar,
    this.pan,
    this.kycStatus = 'NOT_SUBMITTED',
    required this.isActive,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      password: json["password"] ?? "",
      role: json["role"] ?? "",
      gender: json["gender"],
      aadhaar: json["aadhaar"],
      pan: json["pan"],
      kycStatus: json["kycStatus"] ?? "NOT_SUBMITTED",
      isActive: json["isActive"] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "phone": phone,
      "password": password,
      "role": role,
      "gender": gender,
      "aadhaar": aadhaar,
      "pan": pan,
      "kycStatus": kycStatus,
      "isActive": isActive,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? role,
    String? gender,
    String? aadhaar,
    String? pan,
    String? kycStatus,
    bool? isActive,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      role: role ?? this.role,
      gender: gender ?? this.gender,
      aadhaar: aadhaar ?? this.aadhaar,
      pan: pan ?? this.pan,
      kycStatus: kycStatus ?? this.kycStatus,
      isActive: isActive ?? this.isActive,
    );
  }
}