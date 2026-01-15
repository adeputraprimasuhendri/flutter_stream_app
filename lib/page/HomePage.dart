import 'package:app/page/CryptoPage.dart';
import 'package:app/page/PricePage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: (){
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => CryptoPage(),
                  ),
                );
              }, child: Text("Sample Webscoket")),
              ElevatedButton(onPressed: (){
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => PricePage(),
                  ),
                );
              }, child: Text("Sample Stream"))
            ],
          ),
        ),
      ),
    );
  }
}
