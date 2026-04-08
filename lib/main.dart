import 'package:flutter/material.dart';
import 'package:flutter_application_1/second_page.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(89, 27, 136, 142),
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  Widget _buildWireframeBox({required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      height: 100,
      width: 80,
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromARGB(136, 14, 8, 0), width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
              child: const Text('Menu'),
            ),
            const ListTile(
              leading: Icon(Icons.account_box),
              title: Text('Account'),
            ),
            const ListTile(
              leading: Icon(Icons.settings_applications_sharp),
              title: Text('Settings'),
            ),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),

            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  color: const Color.fromARGB(255, 86, 60, 157),
                  child: const Icon(Icons.people_alt, size: 80),
                ),

                _buildWireframeBox(
                  child: const Center(child: Text('text')),
                ),

                _buildWireframeBox(
                  child: Image.asset(
                    'assets/images/radha.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            GestureDetector(
              onDoubleTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SecondPage(),
                  ),
                );
              },
              child: const Text(
                'Double tap to go to Second Page',
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              child: const Text('elevated button'),
            ),
          ],
        ),
      ),

      // 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // 
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.message_rounded),
            label: 'messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call_sharp),
            label: 'calls',
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}