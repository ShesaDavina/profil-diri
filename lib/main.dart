// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
// import 'Page2.dart';
import 'page_2.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: home(), // halaman awal ketika program pertama dijalankan
));

class home extends StatelessWidget {
  const home({ Key? key }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width, // lebar idatur sesuai dengan lebar layar
        height: MediaQuery.of(context).size.height, // lebar diatur sesuai dengan tinggi layar
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),

        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.shortestSide,
              padding: EdgeInsets.all(20.0),
              alignment: Alignment.center,
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0),),
                color: Color.fromRGBO(200, 237, 255, 0.597),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      CircleAvatar(
                        radius: 100.0,
                        backgroundImage: 
                        AssetImage("images/profil.jpeg"),
                      ),
                      Text("Shesa Davina Putri",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, color: Colors.black)
                      ),

                      Text("Vocational High School Student at SMK Wikrama Bogor",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Color.fromARGB(248, 48, 13, 145))
                      ),

                      TextButton(onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => page_2()),
                        );
                      }, child: Text('See More'))
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}