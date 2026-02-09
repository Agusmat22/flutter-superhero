import 'package:flutter/material.dart';
import 'package:flutter_superhero/data/model/superhero_detail_response.dart';
import 'package:flutter_superhero/data/model/superhero_response.dart';
import 'package:flutter_superhero/data/repository_superhero.dart';
import 'package:flutter_superhero/screens/superhero_detail_screen.dart';

class SuperheroSearchScreen extends StatefulWidget {
  const SuperheroSearchScreen({super.key});

  @override
  State<SuperheroSearchScreen> createState() => _SuperheroSearchScreenState();
}

class _SuperheroSearchScreenState extends State<SuperheroSearchScreen> {
  //Con late decimos que no inicializamos el FUTURE, pero que en algun momento le vamos a dar un valor.
  Future<SuperheroResponse?>? _superHeroInfo;
  RepositorySuperhero _repositorySuperhero = RepositorySuperhero();
  bool _isEmpty = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Superhero searchs"), backgroundColor: Color.fromARGB(255, 193, 37, 26), foregroundColor: Colors.white,),
      body: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 240, 238, 238)
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Buscar un superheroe",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (text) => {
                  setState(() {
                    _isEmpty = text == ""? true : false;
                    _superHeroInfo = _repositorySuperhero.fetchSuperheroInfo(
                      text,
                    );
                  }),
                },
              ),
            ),
            bodyList(),
          ],
        ),
      ),
    );
  }

  FutureBuilder<SuperheroResponse?> bodyList() {
    return FutureBuilder(
      future: _superHeroInfo,
      builder: (context, snapshot) {
        if(_isEmpty) return Center(child: Text("Introduce su nombre"));

        if (snapshot.connectionState == ConnectionState.waiting) {
          //Significa que esta esperando la respuesta del servidor
          return CircularProgressIndicator(); //Es un circulo de loading mientras se carga los datos
        } else if (snapshot.hasError) {
          return Text("Error: ${snapshot.error}");
        } else if (snapshot.hasData) {
          var superheroList = snapshot.data?.result;
          return Expanded(
            child: ListView.builder(
              itemCount: superheroList?.length ?? 0,
              itemBuilder: (context, index) {
                if (superheroList != null) {
                  return itemSuperhero(superheroList[index]);
                }
              },
            ),
          );
        }

        return Text("No hay resultados");
      },
    );
  }

  Padding itemSuperhero(SuperheroDetailResponse item) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SuperheroDetailScreen(superhero: item),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.red,
          ),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Image.network(
                  item.url,
                  height: 270,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  alignment: Alignment(0, -0.6),
                  headers: const {
                    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
                    'Referer': 'https://www.superherodb.com/',
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.broken_image, size: 80);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(item.name,style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
