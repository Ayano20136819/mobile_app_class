import 'package:flutter/material.dart';

void main() {
  runApp(MyFirstFlutterApp());
}

class MyFirstFlutterApp extends StatelessWidget {
  const MyFirstFlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 201, 250, 223),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          spacing: 10,
          children: [
            ElevatedButton(onPressed: () {}, child: const Text('Search')),
            ElevatedButton(onPressed: () {}, child: const Text('Menu')),
            ElevatedButton(onPressed: () {}, child: const Text('Contact')),
            Divider(),
            ElevatedButton(onPressed: () {}, child: const Text('About')),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text('My First App!'),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          Icon(Icons.person),
          ElevatedButton(onPressed: () {}, child: Icon(Icons.settings)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const Image(
                image: NetworkImage(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                ),
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Icon(Icons.favorite, color: Colors.pink, size: 30),
                  Icon(Icons.wifi, color: Colors.green, size: 30),
                  Icon(Icons.menu, color: Colors.lightBlue, size: 30),
                ],
              ),
              const Text('Hello World!'),

              Container(
                padding: EdgeInsets.fromLTRB(50, 10, 50, 10),

                color: Theme.of(context).highlightColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Text('Welcome to my amazing flutter application :)'),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text('Login'),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text('Sign Up'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
