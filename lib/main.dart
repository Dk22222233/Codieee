import 'package:flutter/material.dart';
import 'quizpage.dart';
import 'scorepage.dart';

void main(){
  runApp(MyApp());
}
///---------------------Main Stateful Class-------------------
class MyApp extends StatefulWidget{
  const MyApp({super.key});
  @override
  State<MyApp> createState()=> _MyApp();
}
///--------------------Main State Class that switches b/w screens-----------------------------------
class _MyApp extends State<MyApp>{
  int _index=0;
///---------------------List of Pages------------------------------
List<Widget> pages=[
  Home(),
  QuizPageNavigator(),  
  Score(),
];
///------------------List of NavBarItems---------------------------
 final List<BottomNavigationBarItem> _items=[
    BottomNavigationBarItem(
      icon: Icon(Icons.home,),
      label: 'Home'
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.quiz_rounded,),
      label: 'Quiz'
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.school_rounded,),
      label: 'Score'
    ),
  ];
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              onPressed: (){}, 
              icon: Icon(Icons.notifications,color: Colors.white,)
            ),
          ],
          backgroundColor: Colors.lightGreenAccent,
          centerTitle: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(23),
              bottomRight: Radius.circular(23)
            ),
          ),
          title: Text('Codiee',style: TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:38),),
        ),
///----------------BottomNavBar---------------------------------------        
        bottomNavigationBar: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(23),
            topRight: Radius.circular(23),
          ),
          child: BottomNavigationBar(
            items:_items,
            backgroundColor: Colors.lightGreenAccent,
            currentIndex: _index,
            selectedItemColor: Colors.white,
            iconSize: 28,
            unselectedItemColor: Colors.black,
            unselectedFontSize: 16,
            selectedFontSize: 20,
            onTap:(index){
              setState(() {
                _index=index;
              });
            }
          ),
        ),
///-------------------------IndexedStack create all Widgets at same time------------------------------------
        body: IndexedStack(
          index: _index,
          children:pages,
        ),
      ),
    );
  }
}
///-----------------------Home page----------------------------
class Home extends StatelessWidget{
  const Home({super.key});
  @override
  Widget build (BuildContext context){
    return Center(
    
    child:  Container(
              height: 220,
              width: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18)
              ),
              child: Image.asset('assets/images/logo.png',
              fit: BoxFit.cover,),
            ),
    );
  }
}
