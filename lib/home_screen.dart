import 'package:calculator_app/components/my_button.dart';
import 'package:flutter/material.dart';

import 'package:math_expressions/math_expressions.dart';
import 'constant.dart' show orangeColor, whiteColor;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var userinput ='';
  var answer ='';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Align(
                          alignment: Alignment.bottomRight,
                            child: Text(userinput.toString(),style: TextStyle(fontSize: 30,color: whiteColor),)),
                        SizedBox(height: 15,),
                        Align(
                          alignment: Alignment.bottomRight,
                            child: Text(answer.toString(),style: TextStyle(fontSize: 30,color: whiteColor),)),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Row(
                          children: [
                            MyButton(title: 'AC',onpress: (){
                              userinput ='';
                              answer ='';
                              setState(() {

                              });
                            },),
                            MyButton(title: '+/-',onpress: (){
                              userinput+='+/-';
                              setState(() {

                              });

                            },),
                            MyButton(title: '%',onpress: (){
                              userinput+='%';
                              setState(() {

                              });

                            },),
                            MyButton(title: '/',color: orangeColor,onpress: (){
                              print('tab');

                              userinput+='/';
                              setState(() {

                              });

                            },),
                          ]
                      ),
                      Row(
                          children: [
                            MyButton(title: '7',onpress: (){
                              userinput+='7';
                              setState(() {

                              });
                            },),
                            MyButton(title: '8',onpress: (){
                              userinput+='8';
                              setState(() {

                            });
                            },),
                            MyButton(title: '9',onpress: (){
                              userinput+='9';
                              setState(() {

                              });
                            },),
                            MyButton(title: 'x',color: orangeColor,onpress: (){
                              print('tab');

                              userinput+='x';
                              setState(() {

                              });

                            },),
                          ]
                      ),
                      Row(
                          children: [
                            MyButton(title: '4',onpress: (){
                              userinput+='4';
                              setState(() {

                              });
                            },),
                            MyButton(title: '5',onpress: (){
                              userinput+='5';
                              setState(() {

                              });
                            },),
                            MyButton(title: '6',onpress: (){
                              userinput+='6';
                              setState(() {

                              });
                            },),
                            MyButton(title: '-',color: orangeColor,onpress: (){
                              print('tab');

                              userinput+='-';
                              setState(() {

                              });

                            },),
                          ]
                      ),
                      Row(
                          children: [
                            MyButton(title: '1',onpress: (){
                              userinput+='1';
                              setState(() {

                              });
                            },),
                            MyButton(title: '2',onpress: (){
                              userinput+='2';
                              setState(() {

                              });
                            },),
                            MyButton(title: '3',onpress: (){
                              userinput+='3';
                              setState(() {

                              });
                            },),
                            MyButton(title: '+',color: orangeColor,onpress: (){
                              print('tab');

                              userinput+='+';
                              setState(() {

                              });

                            },),
                          ]
                      ),
                      Row(
                          children: [
                            MyButton(title: '0',onpress: (){
                              userinput+='0';
                              setState(() {

                              });
                            },),
                            MyButton(title: '.',onpress: (){
                              userinput+='.';
                              setState(() {

                              });
                            },),
                            MyButton(title: 'Del',onpress: (){
                              userinput = userinput.substring(0,userinput.length-1);
                              setState(() {

                              });
                            },),
                            MyButton(title: '=',color: orangeColor,onpress: (){
                              print('tab');
                              equalpress();
                              setState(() {

                              });


                            },),
                          ]
                      ),
                  ],),
                )



              ],
            ),
          )
      ),

    );
  }
  void equalpress(){
    String finaluserinput = userinput;
    finaluserinput = userinput.replaceAll('x', '*');
    GrammarParser p = GrammarParser();
    Expression expression =p.parse(finaluserinput);
    ContextModel contextModel=ContextModel();

    double eval =expression.evaluate(EvaluationType.REAL, contextModel);
    answer = eval.toString();

  }
}



