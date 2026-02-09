class SuperheroPowerstatResponse {
  final String intelligence;
  final String strength;
  final String speed;
  final String durability;
  final String power;
  final String combat;

  SuperheroPowerstatResponse({
    required this.intelligence,
    required this.strength,
    required this.speed,
    required this.durability,
    required this.power,
    required this.combat,
  });

  factory SuperheroPowerstatResponse.fromJson(Map<String, dynamic> json)
  {
    return SuperheroPowerstatResponse(
      intelligence: json["intelligence"],
      strength: json["strength"],
      speed: json["speed"],
      durability: json["durability"],
      power: json["power"],
      combat: json["combat"]
    );
  }
}
