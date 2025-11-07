class UserModel {
  int? id;
  String name;
  int totalBalance;
  int income;
  UserModel({
    required this.name,
    required this.totalBalance,
    required this.income,
    this.id,
  });
  Map<String, dynamic> tomap() {
    return {"NAME": name, "BALANCE": totalBalance, "INCOME": income, "ID": id};
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['ID'],
      name: map['NAME'],
      totalBalance: map['BALANCE'],
      income: map['INCOME'],
    );
  }
}
