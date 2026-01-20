class JsonModel {
  List<UserModel> users;
  int total;
  int skip;
  int limit;
  JsonModel({
    required this.limit,
    required this.skip,
    required this.users,
    required this.total,
  });

  factory JsonModel.fromJson(Map<String, dynamic> jsonList) {
    List<UserModel> listUsers = [];
    for(var data in jsonList["users"]){
      print(data);
      var eachData = UserModel.fromJson(data);
      listUsers.add(eachData);
    }
    return JsonModel(
      limit: jsonList["limit"],
      skip: jsonList["skip"],
      users: listUsers,
      total: jsonList["total"],
    );
  }
}

class UserModel {
   AddressModel address;
  num age;
  String birthDate;
  CompanyModel company;
  String firstName;
  String gender;
  String image;
  String lastName;
  String phone;
  String role;
  String university;
  String userAgent;
  UserModel({
    required this.phone,
    required this.age,
    required this.address,
    required this.birthDate,
    required this.gender,
    required this.company,
    required this.firstName,
    required this.image,
    required this.lastName,
    required this.role,
    required this.university,
    required this.userAgent,
  });
  factory UserModel.fromJson(Map<String, dynamic> userData) {
    return UserModel(
      phone: userData["phone"],
      age: userData["age"],
      address: AddressModel.fromJson(userData["address"]),
      birthDate: userData["birthDate"],
      gender: userData["gender"],
      company: CompanyModel.fromJson(userData["company"]),
      firstName: userData["firstName"],
      image: userData["image"],
      lastName: userData["lastName"],
      role: userData["role"],
      university: userData["university"],
      userAgent: userData["userAgent"],
    );
  }
}

class AddressModel {
  String address;
  String city;
  String country;
  String postalCode;
  String state;
  AddressModel({
    required this.address,
    required this.state,
    required this.city,
    required this.country,
    required this.postalCode,
  });
  factory AddressModel.fromJson(Map<String, dynamic> addressData) {
    return AddressModel(
      address: addressData["address"],
      state: addressData["state"],
      city: addressData["city"],
      country: addressData["country"],
      postalCode: addressData["postalCode"],
    );
  }
}

class CompanyModel {
  String department;
  String name;
  String title;
  CompanyModel({
    required this.title,
    required this.name,
    required this.department,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> companyData) {
    return CompanyModel(
      title: companyData["title"],
      name: companyData["name"],
      department: companyData["department"],
    );
  }
}
