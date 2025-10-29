import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Menu lateral (Drawer)',
      home: home(),
    );
  }
}

class home extends StatelessWidget {
  const home({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.only(top:5.0, left: 5.0, right: 5.0),
          children: [
            DrawerHeader(
              child: Text('Opciones', style: TextStyle(color: const Color.fromARGB(255, 180, 26, 142), fontSize: 25, fontWeight: FontWeight.bold)),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 67, 209, 211),
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage('images/header.jpg'),
                ),
              ),
            ),
              ListTile(
                leading: Icon(Icons.home, color: const Color.fromARGB(255, 180, 26, 142)),
                title: Text('Inicio', style: TextStyle(color: const Color.fromARGB(255, 180, 26, 142), fontSize: 18)),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder:(context) => Principal()));
                },
              ),
              ListTile(
                title: Text('Catalogos'),
                leading: Icon(Icons.business_sharp),
                onTap:(){},
              ),
              ListTile(
                title: Text('Consultas'),
                leading: Icon(Icons.medical_information),
                onTap:(){},
              ),
              ListTile(
                title: Text('Configuracion'),
                leading: Icon(Icons.settings),
                onTap:(){},
              ),
              ListTile(
                title: Text('Cerrar Sesion'),
                leading: Icon(Icons.logout),
                onTap:(){},
              ),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text('Menu lateral (Drawer)'),
      ),
      body: const Center(
        child: Text('Hello World'),
      ),
    );
  }
}
class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina Principal'),
      ),
      body: const Center(
        child: Text('Pagina Principal'),
      ),
    );
  }
}