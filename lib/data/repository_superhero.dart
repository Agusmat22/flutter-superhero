import 'dart:convert';

import 'package:flutter_superhero/data/model/superhero_response.dart';
import 'package:http/http.dart' as http;

const urlBase = "https://superheroapi.com/api/0ba9f9fdbcf405998579adae409c01a9";

//Para consumir apis o backend hay que agregar en el pubspec.yaml, dentro de dependencias al mismo nivel de fltuter "http:^1.3.0"

class RepositorySuperhero {

  Future<SuperheroResponse?> fetchSuperheroInfo(String name) async {
    final response = await http.get(
      Uri.parse("$urlBase/search/$name")
    );

    if(response.statusCode == 200){
      var decodedJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromJson(decodedJson);
      return superheroResponse;
    }

    return null;
  }

}
