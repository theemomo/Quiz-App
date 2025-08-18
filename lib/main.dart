// import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_basics/pages/home_page.dart';

void main() {
    runApp(const MyApp()); // load the application to be ready for use
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
        
    }
}
