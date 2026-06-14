import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int no = 0;
  String imagelink = "";

  void generateno() {
    setState(() {
      no = Random().nextInt(6) + 1;
      switch (no) {
        case 1:
          imagelink =
              "https://cdn.pixabay.com/photo/2014/04/03/10/24/one-310338_640.png";
          break;
        case 2:
          imagelink =
              "https://cdn.pixabay.com/photo/2014/04/03/10/24/two-310337_1280.png";
          break;
        case 3:
          imagelink =
              "https://tse4.mm.bing.net/th/id/OIP.6eTZXV1C_cQc0X8CnDgvyAAAAA?r=0&w=300&h=300&rs=1&pid=ImgDetMain&o=7&rm=3";
          break;
        case 4:
          imagelink =
              "https://tse3.mm.bing.net/th/id/OIP.e3QjWygivWk1zV2Ug78OwQAAAA?r=0&w=297&h=294&rs=1&pid=ImgDetMain&o=7&rm=3";
          break;
        case 5:
          imagelink =
              "https://tse3.mm.bing.net/th/id/OIP.zcnzY_FlEzi-oy6x1UDBAwAAAA?r=0&w=297&h=294&rs=1&pid=ImgDetMain&o=7&rm=3";
          break;
        case 6:
          imagelink =
              "https://cdn.pixabay.com/photo/2013/07/12/17/39/dice-152178_640.png";
          break;
        default:
          imagelink = "";
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    generateno();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dice App"), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            mainAxisAlignment: .spaceBetween,
            children: [
              SizedBox(
                height: 200,
                width: 200,
                child: Image.network(imagelink),
              ),

              ElevatedButton(
                onPressed: () {
                  generateno();
                  print(no);
                },
                child: Text("roll a dice!!!"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
