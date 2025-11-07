class TrackerModel {
  int? id;
  String amount;
  String description;
  String title;
  String type;
  TrackerModel({
    required this.type,
    required this.title,
    required this.description,
    required this.amount,
    this.id,
  });
  Map<String, dynamic> tomap() {
    return {
      "TITLE": title,
      "DISCRIPTION": description,
      "AMOUNT": amount,
      "ID": id,
      "TYPE": type
    };
  }
}
