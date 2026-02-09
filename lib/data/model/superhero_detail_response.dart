import 'package:flutter_superhero/data/model/superhero_powerstat_response.dart';

class SuperheroDetailResponse {
  final String id;
  final String name;
  final String url;
  final SuperheroPowerstatResponse powerState;
  final String fullname;

  SuperheroDetailResponse({
    required this.id,
    required this.name,
    required this.url,
    required this.powerState,
    required this.fullname
  });

  factory SuperheroDetailResponse.fromJson(Map<String, dynamic> json) {
    return SuperheroDetailResponse(
      id: json["id"],
      name: json["name"],
      url: json["image"]["url"],
      powerState: SuperheroPowerstatResponse.fromJson(json["powerstats"]),
      fullname: json["biography"]["full-name"]
    );
  }
}
