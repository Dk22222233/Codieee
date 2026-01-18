import 'package:flutter/material.dart';
import 'mcqdata.dart';
import 'mcqpage.dart';
class Level extends StatefulWidget{
  final List<MCQDATA> mcqData;
  final int levelNum;
  const Level({
    super.key,
    required this.levelNum,
    required this.mcqData,
  });
  @override
  State<Level> createState()=> _Level();
}
class _Level extends State<Level>{

  ///------------------------------Option Tap Function---------------------------------------------------------
  void onOptionTap(int index){
    //----------isCorrect compare index selected and correct index and give bool value----------
    //---------if index==correctIndex then isCorrect store true else it store false--------------
    final bool isCorrect=index==widget.mcqData[currentQuestionIndex].correctIndex;
    if(_isLocked) return;
    if(isCorrect){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18)
          ),
          duration: Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green,
          content: Text("Hey You Get the right Answer 🎉🎉🎉"),
        )
      );
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18)
          ),
          behavior: SnackBarBehavior.floating, 
          duration: Duration(seconds: 1),
          backgroundColor: Colors.amber,
          content: Text("No Worries Try Again"),
        )
      );
    }
    setState(() {
      selectedIndex=index;
      _isLocked=true;
    });
  }
///-----------------------On Continue Tap Function---------------------------------------------------
  void onContinueTap(){
    if(!_isLocked)return;
/// ------------When active page number is less than total then move to next otherwise pop it------------------------
    setState(() {
      if(currentQuestionIndex<widget.mcqData.length-1){
      currentQuestionIndex++; // This Replace question and option text on render page.
      selectedIndex=-1; // when new page appear it unselect all items and reset selectedIndex.
      _isLocked=false;
      levelProceed+=1/5;
      }
      else{
        Navigator.pop(context);
        //---When new mcq appear progress indicator value reset----------------
        levelProceed=0;
      }
    });
  }
  double levelProceed=0;
  bool _isLocked=false;
  int selectedIndex=-1;
  int currentQuestionIndex=0;
  @override
  Widget build (BuildContext context){
///------------------step is local var which accessed data of MCQDATA class-------------------------
    final step=widget.mcqData[currentQuestionIndex];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: (){
            Navigator.pop(context); 
          }, 
          icon: Icon(Icons.arrow_back_sharp)),
        centerTitle: true,
        title: Text('Level ${widget.levelNum}'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(8), 
          child: LinearProgressIndicator(
            value:levelProceed,
            backgroundColor: Colors.grey[400],
            color: Colors.green,
            minHeight: 8,
            borderRadius: BorderRadius.circular(79),
          )
        ),
      ),
      body: McqPage(
        //----------------setp.question means that question instance is accessed----------------------
        question: step.question, 
        options: step.options, 
        correctIndex: step.correctIndex, 
        onOptionTap:(index)=> onOptionTap(index), 
        onContinueTap: onContinueTap, 
        isLocked: _isLocked, 
        selectedIndex: selectedIndex, 
      ),
    );
  }
}