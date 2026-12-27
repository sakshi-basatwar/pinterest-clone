import 'package:flutter/material.dart';
import 'package:pinterest/screens/page_eight.dart';
import 'package:pinterest/screens/page_five.dart';
import 'package:pinterest/screens/page_four.dart';
import 'package:pinterest/screens/page_one.dart';
import 'package:pinterest/screens/page_seven.dart';
import 'package:pinterest/screens/page_six.dart';
import 'package:pinterest/screens/page_three.dart';
import 'package:pinterest/screens/page_two.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> imageUrls = const [
    'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
    'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
    'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
    'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
    'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
    'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
    'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
    'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('For You'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                'Printable vintage art',
                style: TextStyle(fontWeight: FontWeight.w400),
              ),
            ),
          )
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: imageUrls.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Widget page;
              switch (index) {
                case 0:
                  page = const Page1();
                  break;
                case 1:
                  page = const Page2();
                  break;
                case 2:
                  page = const Page3();
                  break;
                case 3:
                  page = const Page4();
                  break;
                case 4:
                  page = const Page5();
                  break;
                case 5:
                  page = const Page6();
                  break;
                case 6:
                  page = const Page7();
                  break;
                case 7:
                  page = const Page8();
                  break;
                default:
                  page = const Page1();
              }

              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => page),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.grey[200],
                image: DecorationImage(
                  image: NetworkImage(imageUrls[index]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


