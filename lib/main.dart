import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Mainpage()));
}
class Mainpage extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          Container(
              color: Colors.blueAccent,
              height:MediaQuery.of(context).size.height/2,
              width:double.infinity,
              child: Center(
                child:MaterialButton(
                  color: Colors.white,
                  shape: CircleBorder(),
                  height:150,
                  minWidth: 150,
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Gamepage()));
                  },
                  child: Text("START"),
                ),
              ),
          ),
          Container(
              color:Colors.redAccent,
              height:MediaQuery.of(context).size.height/2,
              width:double.infinity,
              child: Center(
                child:MaterialButton(
                  color: Colors.white,
                  shape: CircleBorder(),
                  height:150,
                  minWidth: 150,
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Gamepage()));
                  },
                  child: Text("START"),
                ),
              ),
          ),
        ],
      ),
    );
  }
  
}
class Gamepage extends StatefulWidget {
  

  @override
  State<Gamepage> createState() => _GamepageState();
}

class _GamepageState extends State<Gamepage> {
  bool initialized =false;

  int playerAScore = 0;
  int playerBScore = 0;
  double bluecardheight = 0;
  double redcardheight = 0;
  @override
  Widget build(BuildContext context) {
    print("BUILD FUNCTION CALLED");
    print(initialized);
    if (initialized == false){
     bluecardheight = MediaQuery.of(context).size.height/2;
     redcardheight = MediaQuery.of(context).size.height/2;
     
     initialized = true;
    }
    
    return Scaffold(
      body: Column(children: [
        MaterialButton(
          onPressed: () {
            print(bluecardheight);

            setState(() {
              bluecardheight = bluecardheight + 30;
              redcardheight = redcardheight - 30;

              playerBScore = playerBScore + 5;
              
            });
            double winningHeight = MediaQuery.of(context).size.height - 60;

            if (bluecardheight > winningHeight){
              Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(playerBScore,"b")));
            }
          },
          padding: EdgeInsets.zero,
          child: Container(
            width:double.infinity,
            height: bluecardheight,
            color: Colors.blueAccent,
            alignment:Alignment.topLeft,
            padding: EdgeInsets.all(10),
            child: Row(children: [
              Expanded(child: Text("Player B",style: TextStyle(fontSize: 27,fontWeight: FontWeight.bold),),),
              
              Text(playerBScore.toString(),style: TextStyle(fontSize: 27,fontWeight: FontWeight.bold))
            ],)
          ),
        ),
        MaterialButton(
          onPressed: () {
            setState(() {
              redcardheight = redcardheight + 30;
              bluecardheight = bluecardheight - 30;

              playerAScore = playerAScore + 5;
            });

            double screenHeight = MediaQuery.of(context).size.height;
            double winningHeight = MediaQuery.of(context).size.height - 60;

            print(screenHeight);
            print(winningHeight);

            if (redcardheight > winningHeight){
              Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(playerAScore,"a")));
            }

          },
          padding: EdgeInsets.zero,
          child: Container(
            width:double.infinity,
            height: redcardheight,
            color: Colors.redAccent,
            alignment:Alignment.bottomRight,
            padding: EdgeInsets.all(10),
            child: Row(children: [
              Expanded(child: Text("Player A",style: TextStyle(fontSize: 27,fontWeight: FontWeight.bold),),),
              
              Text(playerAScore.toString(),style: TextStyle(fontSize: 27,fontWeight: FontWeight.bold))
            ],)
          ),
        )
        
      ],),
    );
  }
}


class ResultPage extends StatelessWidget {
  
  int score = 0;
  String player = "";

  ResultPage(this.score,this.player);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: player == 'a' ? Colors.redAccent : Colors.blueAccent ,
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(score.toString(),style:TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),
            Text(player == 'a'? "PLAYER A WON THE GAME" : "PLAYER B WON THE GAME",style:TextStyle(fontSize: 25,)),
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              color: Colors.white ,
              child: Text("Restart The Game"),
            

            )
          ],
        ),
      )
    );
  }
}