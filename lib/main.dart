import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Namo World',
      theme: ThemeData(
        fontFamily: 'maa',
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 30, 94, 45)),
      ),
      home: const MyHomePage(title: 'Namo shop'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController();
  double _total = 0;
  double _change = 0;


  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).
        colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          shopNameText(),
          Image.asset("assets/lisa.PNG", height: 200,),
          priceTextField(),
          SizedBox(height: 20,),
          amountNumberField(),
          SizedBox(height: 20,),
          calculateButton(),
          showTotalText(),
          SizedBox(height: 20,),
          getMoneyNumberField(),
          SizedBox(height: 20,),
          calculateChangeButton(),
          SizedBox(height: 20,),
          showChangeText(),
        ],
      )
    );
  }
  Widget shopNameText(){
    return Text(
      widget.title,
      style: TextStyle(
        fontFamily: "maa",
        fontSize: 40,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        color: Colors.blue,
      ),
    );
  }
  Widget priceTextField(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child:TextField(
        controller: price,
        //style: TextStyle(fontFamily: "maa"), #custom css(inline)
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "Price per item"
        ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
    )
    );
  }
  Widget amountNumberField(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child:TextField(
        controller: amount,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "Amount of Item"
        ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
    )
    );
  }
  Widget getMoneyNumberField(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child:TextField(
        controller: change,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "Get money"
        ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
    )
    );
  }
  Widget calculateButton(){
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: (){
          if(price.text.isNotEmpty && amount.text.isNotEmpty){
            setState(() {
              _total = double.parse(price.text) * double.parse(amount.text);
            });
          }
        },
        child: Text("Calculate Total"),
      )
    );
  }
  Widget calculateChangeButton(){
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: (){
          if(change.text.isEmpty){
            return;
          }
          var money = double.parse(change.text);
          if(money < _total){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("money is not enough")),
            );
            return;
          }
          setState(() {
            _change = money - _total;
          });
        },
        child: Text("Calculate Change"),
      )
    );
  }
  Widget showChangeText(){
    return Text("Change : $_change Baht");
  }
  Widget showTotalText(){
    return Text("total : $_total Baht");
  }
  
}

