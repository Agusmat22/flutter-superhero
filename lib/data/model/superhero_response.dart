

import 'package:flutter_superhero/data/model/superhero_detail_response.dart';

class SuperheroResponse {

  final String response;
  final List<SuperheroDetailResponse> result;


  SuperheroResponse({required this.response, required this.result});

  /// Parsea una respuesta http al modelo. No puedo castear automaticamente todos los objetos. Algunos hay que hacerlos manuales
  factory SuperheroResponse.fromJson(Map<String,dynamic> json){
    //Convierto el json a una list
    var list = json["results"] as List;
    //Mapeo el json al modelo
    List<SuperheroDetailResponse> heroList= list.map((hero) => SuperheroDetailResponse.fromJson(hero)).toList(); 

    return SuperheroResponse(
      response: json["response"],
      result: heroList
    );
  }

}