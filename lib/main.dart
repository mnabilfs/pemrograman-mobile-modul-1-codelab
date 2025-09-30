import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// Fungsi untuk menghasilkan string dan angka random
String generateRandomString() {
  const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  return List.generate(10, (index) => characters[random.nextInt(characters.length)]).join();
}

int generateRandomNumber() {
  Random random = Random();
  return random.nextInt(100); // 0 - 99
}

/// Main App
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateless vs Stateful Demo',
      debugShowCheckedModeBanner: false,
      home: MainMenuPage(),
    );
  }
}

/// Menu Utama
class MainMenuPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pilih Implementasi')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text('Stateless Random String and Number'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StatelessRandomPage()),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Stateful Random String and Number'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StatefulRandomPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
// 1. Stateless Implementation
///////////////////////////////////////////////////////////////////////////////

class StatelessRandomPage extends StatelessWidget {
  final String randomString = generateRandomString();
  final int randomNumber = generateRandomNumber();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Stateless Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Random String: $randomString'),
            Text('Random Number: $randomNumber'),
            SizedBox(height: 30),
            ElevatedButton(
              child: Text('Lihat Detail'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StatelessDetailPage(
                      dataString: randomString,
                      dataNumber: randomNumber,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class StatelessDetailPage extends StatelessWidget {
  final String dataString;
  final int dataNumber;

  StatelessDetailPage({required this.dataString, required this.dataNumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail (Stateless)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Data String: $dataString'),
            Text('Data Number: $dataNumber'),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Kembali'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
// 2. Stateful Implementation
///////////////////////////////////////////////////////////////////////////////

class StatefulRandomPage extends StatefulWidget {
  @override
  _StatefulRandomPageState createState() => _StatefulRandomPageState();
}

class _StatefulRandomPageState extends State<StatefulRandomPage> {
  String currentString = generateRandomString();
  int currentNumber = generateRandomNumber();

  void _generateNewData() {
    setState(() {
      currentString = generateRandomString();
      currentNumber = generateRandomNumber();
    });
  }

  void _navigateToDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StatefulDetailPage(
          dataString: currentString,
          dataNumber: currentNumber,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Stateful Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Current String: $currentString'),
            Text('Current Number: $currentNumber'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _generateNewData,
              child: Text('Generate Baru'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _navigateToDetail,
              child: Text('Lihat Detail'),
            ),
          ],
        ),
      ),
    );
  }
}

class StatefulDetailPage extends StatelessWidget {
  final String dataString;
  final int dataNumber;

  StatefulDetailPage({required this.dataString, required this.dataNumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail (Stateful)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Data String: $dataString'),
            Text('Data Number: $dataNumber'),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Kembali'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
