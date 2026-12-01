
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Container(
            margin: EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 60),
              Image.asset('lib/image/logo.jpg',width: 120,height: 129,),
              const SizedBox(height: 60),
              const Text(
                "EAST AFRICA UNIVERSITY",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const Text(
                "GOROWE COMPUS",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  labelText: "ENTER NAME",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),

              const SizedBox(height: 10),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "ENTER PASSWORD",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.key),
                ),
              ),

              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(350.0, 50.0),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                
                onPressed: () {},
                child: Text("LOGIN",style: TextStyle(fontSize: 20, color: Colors.red)),
              ),
            ],
          ),
          ),
        ),
      ),
    ),
  );
}
