import 'package:flutter/material.dart';
import 'send_money_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("WePay"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          const Icon(
            Icons.account_balance_wallet,
            size: 80,
          ),

          const Text(
            "₹ 50,000",
            style: TextStyle(
              fontSize: 30,
            ),
          ),

          const Text(
            "Available Balance",
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SendMoneyScreen(),
                ),
              );
            },
            child: const Text("Send Money"),
          ),
        ],
      ),
    );
  }
}