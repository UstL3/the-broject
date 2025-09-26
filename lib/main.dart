import 'dart:io';
import 'package:flutter/material.dart';
import 'package:dart_ping/dart_ping.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Network Tool App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Network Tool Home')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.network_check,size: 100,color: Colors.blue,),
              SizedBox(height: 20),
              Text(
                'Welcome to Network Tool App',
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                icon: Icon(Icons.arrow_forward),
                label: Text('Open Network Tool'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                   textStyle: TextStyle(fontSize: 20)
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (gg) => NetworkToolScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NetworkToolScreen extends StatefulWidget {
  const NetworkToolScreen ({super.key});
  @override
  _NetworkToolScreenState createState() => _NetworkToolScreenState();
}

class _NetworkToolScreenState extends State<NetworkToolScreen> {
  final TextEditingController ipController = TextEditingController();
  final TextEditingController portController = TextEditingController();
  List<String> pingResults = [];
  String portResult = '';
  bool isPinging = false;
  bool isScanningPort = false;

  //دالة ping
  void performPing() async {
    final ip = ipController.text.trim();
    if (ip.isEmpty) return;

    setState(() {
      pingResults.clear();
      isPinging = true;
    });

    final ping = Ping(ip, count: 4);
    await for (final event in ping.stream) {
      setState(() {
        pingResults.add('${event.response?.time?.inMilliseconds ?? 'timeout'} ms');
      });
    }

    setState(() {
      isPinging = false;
    });
  }

  // دالة port
  void scanPort() async {
    final ip = ipController.text.trim();
    final port = int.tryParse(portController.text.trim());
    if (ip.isEmpty || port == null) return;

    setState(() {
      portResult = 'Scanning port $port...';
      isScanningPort = true;
    });

    try {
      final socket = await Socket.connect(ip, port, timeout: Duration(seconds: 2));
      socket.destroy();
      setState(() {
        portResult = 'Port $port is OPEN';
      });
    } catch (e) {
      setState(() {
        portResult = 'Port $port is CLOSED';
      });
    } finally {
      setState(() {
        isScanningPort = false;
      });
    }
  }

  //تم الدمج

}