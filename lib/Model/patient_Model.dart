class PatientModel {
  final String pName;
  final String package;
  final String date;
  final String name;

  PatientModel({
    required this.pName,
    required this.package,
    required this.date,
    required this.name,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      pName: json['name'],
      package: json['package'],
      date: json["date"],
      name: json["name"],
    );
  }
}
