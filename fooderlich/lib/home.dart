import 'package:flutter/material.dart';
import 'card1.dart';
import 'card2.dart';
import 'card3.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() {
   return _HomeState();
  }
}

   class _HomeState extends State<Home>{
    int _selectedIndex = 0;

    static List<Widget> pages = <Widget>[
    const Card1(),
    const card2(),
    const card3(),
];
// 9
    void _onItemTapped(int index) {
      setState(() {
      _selectedIndex = index;
      });
    }
     @override
     Widget build(BuildContext context) {
      return Scaffold(
       appBar: AppBar(
        centerTitle: true,
          title: Text( 
          'Fooderlich',
          // 2
          style: Theme.of(context).textTheme.titleLarge,
          ),
          ),
          body: pages[_selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: const[
              BottomNavigationBarItem(
                icon:Icon(Icons.card_giftcard),
                label: 'Card 1',
                 ),
                 BottomNavigationBarItem(
                icon:Icon(Icons.card_giftcard),
                label: 'Card 2',
                 ),
                 BottomNavigationBarItem(
                icon:Icon(Icons.card_giftcard),
                label: 'Card 3',
                 ),
            ],
            ),
                );
              }
            }