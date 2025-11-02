import 'package:bee_chem/core/utils/save_data.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String res = "";

  @override
  void initState() {
    super.initState();
    getEmail();
  }

  Future<void> getEmail() async {
    final savedData = await SaveData.getString();
    setState(() {
      res = savedData ?? "Home Page";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(res, style: TextStyle(fontSize: 20))),
    );
  }
}
