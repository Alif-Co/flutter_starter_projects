import 'package:flutter/material.dart';

void main(){
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: homePage()
  ));
}


//MediaQuery akan mengembalikan nilai dari ukuran layar yang digunakan
//LayoutBuilder akan mengembalikan nilai ukuran dari widget yang dugunakan
class homePage extends StatelessWidget{
  const homePage({super.key});

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body : Row(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints)
              
              {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    Text('MediaQuery : ${screensize.width.toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'Inter'),
                    textAlign: TextAlign.center),

                    Text('LayoutBuilder : ${constraints.maxWidth}', 
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'Inter'),
                    textAlign: TextAlign.center)
                  ],

                );
              }

              )
              ),

          Expanded(
            flex: 2 ,
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints)
              
              {
                return Container(
                  color: Colors.white, 
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'MediaQuery : ${screensize.width.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.blueGrey, fontSize: 15),
                        textAlign: TextAlign.center,
                      ),

                      Text(
                        'LayoutBuilder: ${constraints.maxWidth}',
                        style: const TextStyle(color: Colors.blueGrey, fontSize: 15),
                        textAlign: TextAlign.center,
                      ),

                    ],
                  ),
                );
              }
              
              ),
              
              )
          
        ],
      )
      
    );
  }

}