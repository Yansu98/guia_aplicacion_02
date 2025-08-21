//import 'dart:io';
import 'package:flutter/material.dart';
import 'package:guia_aplicacion_01/screens/home_screen.dart'; // Importar la pantalla HomeScreen
void main() => runApp(const MyApp()); // Primera llamada de la app

class MyApp extends StatelessWidget {
  // StatelessWidget = "clase dinámica"
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // hacer wrap del container
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // widget constante
      title: "Libro de las Plantas",
      home: PlantsBook(), // MaterialApp
    );
  }
}

class PlantsBook extends StatelessWidget {
  const PlantsBook({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber.shade300,
          title: const Text('Medicina Natural',
            style: TextStyle(color: const Color.fromARGB(255, 8, 8, 8))),
          bottom: TabBar(
            indicatorColor: Colors.blue,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white,
            tabs: [
              Tab(
                icon: Icon(Icons.home),
                text: 'Home',
              ),
              Tab(
                icon: Icon(Icons.question_mark),
                text: 'Question',
              ),
              Tab(
                icon: Icon(Icons.people),
                text: 'People',
              ),
              Tab(
                icon: Icon(Icons.info),
                text: 'Info',
              ),
            ],
          ),
        ), // AppBar
        body: TabBarView(children: [HomeScreen()])),
     ); // DefaultTabController
  }
}
