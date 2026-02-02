import 'package:flutter/material.dart';
import 'package:fooderlich/fooderlich_theme.dart';


// ignore: camel_case_types
class card2 extends StatelessWidget {
  const card2({super.key});
// 1
final String category = 'Recommend';
final String title = 'Beef Salad Bowl';
final String description = 'Tender beef with fresh greens.';
final String chef = 'Chef Maria';
// 2

  @override
  Widget build(BuildContext context) {
  // 3
  return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints.expand(width: 350, height: 450),
        decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/mag2.jpg'),
              fit: BoxFit.cover,
            ),
            // 7
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
       ),
       child: Stack(
              children: [
              Text(category, style:FooderlichTheme.darkTextTheme.bodyLarge),
              Positioned(
                top: 20,
                child: Text(title,style: FooderlichTheme.darkTextTheme.titleLarge),
                ),
               Positioned(
                bottom: 30,
                right: 0,
                child: Text(description,style: FooderlichTheme.darkTextTheme.titleLarge),
                ),
                 Positioned(
                bottom: 10,
                right: 0,
                child: Text(chef,style: FooderlichTheme.darkTextTheme.titleLarge),
                ),
              ],
            ),
      ),
    );
  }
}