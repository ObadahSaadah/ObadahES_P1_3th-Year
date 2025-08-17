class Campaign {
  int id;
  String title;
  String description;
  String location;
  String raised;
  String target;
  double progress;
  String image;
  bool need_in_kind_donations;
  Campaign({
    required this.id,
    required this.image,
    required this.location,
    required this.title,
    required this.description,
    required this.raised,
    required this.target,
    required this.progress,
    required this.need_in_kind_donations,
  });

  factory Campaign.fromJson(Map<String, dynamic> json) {
    String targetStr = json['goal'] ?? "0";
    String raisedStr = json['cost'] ?? "0";

    double raised = double.tryParse(raisedStr) ?? 0;
    double target = double.tryParse(targetStr) ?? 1;

    double progress = (target != 0) ? (raised / target) : 0;

    return Campaign(
      id: json['id'] ?? "",
      title: json['name'] ?? "",
      description: json['description'] ?? "",
      location: json['location'] ?? "",
      need_in_kind_donations: json["need_in_kind_donations"],
      raised: raisedStr,
      target: targetStr,
      progress: progress.clamp(0.0, 1.0),
      image: "assets/sleeping.png",
    );
  }
}
