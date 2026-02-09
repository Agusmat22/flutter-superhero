import 'package:flutter/material.dart';
import 'package:flutter_superhero/data/model/superhero_detail_response.dart';

class SuperheroDetailScreen extends StatelessWidget {
  final SuperheroDetailResponse superhero;

  const SuperheroDetailScreen({super.key, required this.superhero});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Superhero {{ ${superhero.name} }}"), backgroundColor: const Color.fromARGB(255, 193, 37, 26),foregroundColor: Colors.white,),
      body: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 240, 238, 238),
        ),
        child: Column(
          children: [
            Image.network(
              superhero.url,
              height: 450,
              width: double.infinity,
              fit: BoxFit.cover,
              alignment: Alignment(0, -0.8),
            ),
            Container(
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 193, 37, 26),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  alignment: Alignment(0, 0),
                  width: 220,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Color.fromARGB(255, 210, 60, 49)
                  ),
                  child: Text("${superhero.fullname}", style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),),
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 193, 37, 26),
                ),
                width: double.infinity,
                height: 200,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 80),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.tryParse(superhero.powerState.power ?? '') ?? 0,
                            width: 20,
                            color: const Color.fromARGB(255, 220, 19, 5),
                          ),
                          Text("Power", style: TextStyle(
                            color: const Color.fromARGB(255, 245, 225, 225),
                            fontSize: 16,
                            fontWeight: FontWeight.w600
                          )),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                  
                        children: [
                          Container(
                            height: double.tryParse(superhero.powerState.strength ?? '')?? 0,
                            width: 20,
                            color: Colors.blue,
                          ),
                  
                          Text("Strength" , style: TextStyle(
                            color: const Color.fromARGB(255, 245, 225, 225),
                            fontSize: 16,
                            fontWeight: FontWeight.w600
                          ),),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.tryParse(
                              superhero.powerState.intelligence ?? ''
                            ) ?? 0,
                            width: 20,
                            color: Colors.greenAccent,
                          ),
                          Text("Intelligence", style: TextStyle(
                            color: const Color.fromARGB(255, 245, 225, 225),
                            fontSize: 16,
                            fontWeight: FontWeight.w600
                          )),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.tryParse(superhero.powerState.durability ?? '') ?? 0,
                            width: 20,
                            color: Colors.amberAccent,
                          ),
                          Text("Durability", style: TextStyle(
                            color: const Color.fromARGB(255, 245, 225, 225),
                            fontSize: 16,
                            fontWeight: FontWeight.w600
                          )),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.tryParse(superhero.powerState.combat ?? '') ?? 0,
                            width: 20,
                            color: Colors.black,
                          ),
                          Text("Combat", style: TextStyle(
                            color: const Color.fromARGB(255, 245, 225, 225),
                            fontSize: 16,
                            fontWeight: FontWeight.w600
                          )),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: double.tryParse(superhero.powerState.speed ?? '') ?? 0,
                            width: 20,
                            color: Colors.pink,
                          ),
                          Text("Speed", style: TextStyle(
                            color: const Color.fromARGB(255, 245, 225, 225),
                            fontSize: 16,
                            fontWeight: FontWeight.w600
                          )),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
