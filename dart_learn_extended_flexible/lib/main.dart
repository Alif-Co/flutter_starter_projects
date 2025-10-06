import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpandedFlexiblePage(),
    );
  }
}

//Flexible dan Expanded
class ExpandedFlexiblePage extends StatelessWidget{ // huruf besar sesuai PascalCase
  const ExpandedFlexiblePage ({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SafeArea(child: 
      Column(
        children: [
          Row(
            children: const[ExpandedWidget(), FlexibleWidget()],
          ),
          Row(
            children: const[ExpandedWidget(), ExpandedWidget()],
          ),
          Row(
            children: const[ExpandedWidget(), ExpandedWidget()],
          ),
          Row(
            children: const[FlexibleWidget(), FlexibleWidget()],
          ),
          Row(
            children: const[FlexibleWidget(), ExtendedWidget()],
          )
        ],
      ))
    );
  }

}

class ExpandedWidget extends StatelessWidget{
  const ExpandedWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: 
    Container(
      decoration: BoxDecoration(color: Colors.teal, border: Border.all(color: Colors.green)),
      padding: const EdgeInsets.all(15),
      child: const Text('Expanded Texts Here, this will fill the row or column', style: TextStyle(color: Colors.white, fontSize: 20),)
    ),
    );
  }
}


class FlexibleWidget extends StatelessWidget{
  const FlexibleWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return Flexible(child: 
    Container(
      decoration: BoxDecoration(color: Colors.teal, border: Border.all(color: Colors.green)),
      padding: const EdgeInsets.all(15),
      child: const Text('Flexible Texts Here, this will follow the variable inside', style: TextStyle(color: Colors.white, fontSize: 20),)
    ),
    );
  }
}

class ExtendedWidget extends StatelessWidget{ // ditambahkan biar tidak error
  const ExtendedWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return Flexible(child: 
    Container(
      decoration: BoxDecoration(color: Colors.teal, border: Border.all(color: Colors.green)),
      padding: const EdgeInsets.all(15),
      child: const Text('Extended Texts Here', style: TextStyle(color: Colors.white, fontSize: 20),)
    ),
    );
  }
}