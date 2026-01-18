import 'package:flutter/material.dart';
class McqPage extends StatelessWidget{
  final String question;
  final List options;
  final int correctIndex;
  final ValueChanged onOptionTap;
  final VoidCallback onContinueTap;
  final bool isLocked;
  final int selectedIndex;
 const  McqPage({
    super.key,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.onOptionTap,
    required this.onContinueTap,
    required this.isLocked,
    required this.selectedIndex,
  });
  @override
  Widget build(BuildContext context){
///--------------Local Function for Option tiles Colors----------------------------------
///--------------It just return Colors-----------------------------------
    Color optionColor(int index){
      if (selectedIndex==index && correctIndex==index) return Colors.lightGreen;
      if (selectedIndex==index && correctIndex!=index) return Colors.red;
      return const Color.fromARGB(255, 97, 184, 255);
    }
///------------------Padding give space between it's childs-------------------------------
    return Padding(
        padding: EdgeInsets.all(15),
        child:Column(
          children: [
///---------------------------Container is for question content----------------------------
            Container(
              width: MediaQuery.of(context).size.width*0.3,
              height: MediaQuery.of(context).size.height*0.129,
              decoration: BoxDecoration(
                color:Colors.black,
                borderRadius:BorderRadius.circular(25)
              ),
              child:Center(
                child: Text(question,style: TextStyle(color: Colors.white),),
              )
            ),
///----------------------Expanded used for ListView b/c it require full height-----------------------------------
            Expanded(
              child:ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, index){
///-------------------------------Option Tabs-------------------------------------------------------
                  return Padding(
                    padding: EdgeInsets.all(10),
                    child: GestureDetector(
                      onTap: () => onOptionTap(index),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
///----------------------------Lower layer of option card-------------------------------------------
                          Positioned(
                            bottom: -5,
                            child: Container(
                              height: 70,
                              width:200 ,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.blue[900]
                              ),
                            ),
                          ),
///---------------------------------Upper layer of option card----------------------------------
                          Transform.translate(
                            offset: isLocked? Offset(0, 5):Offset(0, 0),
                            child: AnimatedContainer(
                              height: 70,
                              width:200 ,
                              decoration: BoxDecoration(
                                color: optionColor(index),
                                borderRadius: BorderRadius.circular(20)
                              ),
                              duration:Duration(milliseconds: 50),
                              child: Center(
                                child: Text(options[index],style: TextStyle(color: Colors.black)),),
                            ),
                            )
                        ],
                      ),
                    ),
                  );
                }
              ),
            ),
///------------------------------------Continue Button UI---------------------------------------------------
           GestureDetector(
            onTap:isLocked? onContinueTap:null,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
///----------------------------------Lower layer of Continue button----------------------------------
                Positioned(
                  bottom: -5,
                  child: Container(
                    height: 80,
                    width: 300,
                    decoration: BoxDecoration(
                      color:isLocked?  Colors.green[900]:Colors.grey[900],
                      borderRadius: BorderRadius.circular(20)
                    ),
                  ),
                ),
///---------------------------------Upper layer of Continue button----------------------------------------
                Transform.translate(
                  offset:isLocked? Offset(0, 0):Offset(0, 5),
                  child: AnimatedContainer(
                    height: 80,
                    width: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color:isLocked? const Color.fromARGB(255, 66, 255, 75):Colors.grey
                    ),
                    duration: Duration(milliseconds: 20),
                    child: Center(
                      child: Text("Continue")
                    ),
                  ),
                )
              ],
            ),
           )
          ],
        ),
      
    );
    }
}