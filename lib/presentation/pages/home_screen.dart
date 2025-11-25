import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List pokedex = [];

  dynamic color(index) {
    Color? setColor;

    switch (pokedex[index]["type"][0]) {
      case "Grass":
        setColor = Colors.greenAccent;
      case "Fire":
        setColor = Colors.redAccent;
      case "Water":
        setColor = Colors.blueAccent;
      case "Poison":
        setColor = Colors.purpleAccent;
      case "Electric":
        setColor = Colors.amberAccent;
      case "Rock":
        setColor = Colors.grey;
      case "Ground":
        setColor = Colors.brown;
      case "Psychic":
        setColor = Colors.indigo;
      case "Fighting":
        setColor = Colors.orange;
      case "Bug":
        setColor = Colors.lightGreenAccent;
      case "Ghost":
        setColor = Colors.deepPurpleAccent;
      case "Normal":
        setColor = Colors.white;
      default:
        setColor = Colors.pink;
    }
    return setColor;
  }

  @override
  void initState() {
    super.initState();
    if (mounted) {
      fetchPokeapi();
    }
  }

  @override
  Widget build(BuildContext context) {
    double media = MediaQuery.of(context).size.width;
    double altura = MediaQuery.of(context).size.height;
    return Container(
      width: media,
      height: altura,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(255, 174, 87, 0),
            const Color.fromARGB(255, 38, 32, 26),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Image.asset(
              "assets/pokeball.png",
              color: const Color.fromARGB(255, 200, 199, 199),
              width: 270,
              fit: BoxFit.fitWidth,
            ),
          ),
          Positioned(
            top: 100,
            left: 20,
            child: Text(
              "Pokedex",
              style: TextStyle(color: Colors.black, fontSize: 30),
            ),
          ),
          Positioned(
            top: 150,
            bottom: 0,
            width: media,
            child: Column(
              children: [
                pokedex == null
                    ? Center(child: CircularProgressIndicator())
                    : Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 3 / 5,
                              ),
                          itemCount: pokedex.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 5,
                                horizontal: 10,
                              ),
                              child: InkWell(
                                child: SafeArea(
                                  child: Stack(
                                    children: [
                                      Container(
                                        width: media,
                                        margin: EdgeInsets.only(top: 80),
                                        decoration: BoxDecoration(
                                          color: Colors.black26,
                                          borderRadius: BorderRadius.circular(
                                            25,
                                          ),
                                        ),
                                        child: Stack(
                                          children: [
                                            Positioned(
                                              top: 90,
                                              left: 15,
                                              child: Text(
                                                pokedex[index]["num"],
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 130,
                                              left: 15,
                                              child: Text(
                                                pokedex[index]["name"],
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18,
                                                  color: Colors.white54,
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 170,
                                              left: 15,
                                              child: Container(
                                                padding: EdgeInsets.only(
                                                  left: 10,
                                                  right: 10,
                                                  top: 5,
                                                  bottom: 5,
                                                ),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                ),
                                                child: Text(
                                                  pokedex[index]["type"][0],
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                    color: color(index),
                                                    shadows: [
                                                      BoxShadow(
                                                        color: color(index),
                                                        offset: Offset(0, 0),
                                                        spreadRadius: 1,
                                                        blurRadius: 15,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        alignment: Alignment.topCenter,
                                        child: CachedNetworkImage(
                                          imageUrl: pokedex[index]["img"],
                                          height: 180,
                                          fit: BoxFit.fitHeight,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void fetchPokeapi() {
    var url = Uri.https(
      "raw.githubusercontent.com",
      "/Biuni/PokemonGO-Pokedex/master/pokedex.json",
    );

    http.get(url).then((value) {
      if (value.statusCode == 200) {
        var data = jsonDecode(value.body);
        pokedex = data["pokemon"];
        setState(() {});

        if (kDebugMode) {
          print(pokedex);
        }
      }
    });
  }
}
