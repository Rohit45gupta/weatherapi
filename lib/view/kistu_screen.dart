import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class KistuScreen extends StatefulWidget {
  const KistuScreen({super.key});

  @override
  State<KistuScreen> createState() => _KistuScreenState();
}

class _KistuScreenState extends State<KistuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Kistu")),

    );
  }
}
