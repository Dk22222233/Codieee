import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
/// ------------------Score Statefull Class----------------
class Score extends StatefulWidget{
  const Score({super.key});
  @override
  State<Score> createState()=> _Score();
}
class _Score extends State<Score>{
  @override
  Widget build(BuildContext context){
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                height: 200,
                width: MediaQuery.of(context).size.width*0.3,
                child: Card(
                  elevation: 5,
                  surfaceTintColor:  const Color.fromARGB(255, 255,0, 0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)
                  ),
                  child: Center(
                    child: Text('Beginner ',style: TextStyle(color: Colors.black,fontSize: 28),),
                  ),
                ),
              ),
///--------------Circular Progress Indicator with Percentage in between circle------------------------
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 150,
                    width: 150,
                    child: CircularProgressIndicator(
                      value: 0.6,
                      strokeWidth: 4,
                      color: const Color.fromARGB(255, 0, 255, 8),
                      backgroundColor: Colors.grey[400],
                    ),
                  ),
                  Text('60%')
                ],
              ),
              SizedBox(
                height: 200,
                width: MediaQuery.of(context).size.width*0.3,
                child: Card(
                  elevation: 5,
                  surfaceTintColor: const Color.fromARGB(255, 0, 255, 4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)
                  ),
                  child: Center(
                    child: Text('''    Just 2 levels left to unlock your         
               mastery award''',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 0, 0, 0),
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10,),
          SizedBox(
            height: 50,
            width: 400,
            child:Card(
              color: Colors.grey[600],
              child: Center(
                child: Text("Your Creative Personalized Study Plan",
              style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20), ),
              ),
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: Card(
              elevation: 5,
              surfaceTintColor: Colors.green,
              child: Markdown(
                data: '''
# Python Loops Practice Roadmap (Beginner)

## Day 1 – For Loops Basics
- **Goal:** Understand how `for` loops repeat tasks in Python.  
- **Syntax:** `for i in range(5):`  
- **Practice Ideas:**  
  - Print numbers from 0 to 4.  
  - Loop through a list of fruits (`["apple", "banana", "cherry"]`) and print each fruit with its index.  
  - Experiment: print each fruit in **uppercase**.

---

## Day 2 – While Loops Basics
- **Goal:** Learn loops that continue until a condition changes.  
- **Syntax:** `while condition:`  
- **Practice Ideas:**  
  - Print numbers from 1 to 5 using a while loop.  
  - Create a loop that asks the user to type a word and stops only when they type `"stop"`.  
  - Challenge: Count how many times the user typed a word before stopping.

---

## Day 3 – Loop Control
- **Goal:** Control how loops behave using keywords.  
- **Keywords:**  
  - **break** → exit the loop immediately  
  - **continue** → skip the current iteration and move to the next  
  - **pass** → do nothing, acts as a placeholder  
- **Practice Ideas:**  
  - Loop from 1 to 10, break the loop when the number reaches 5.  
  - Skip printing the number 3 using `continue`.  
  - Use `pass` in an empty loop and observe no errors occur.  
  - Mini-challenge: Print all numbers 1–10 except multiples of 2, stop if number > 8.

---

## Day 4 – Nested Loops
- **Goal:** Learn loops inside loops for patterns and grids.  
- **Syntax:**  
```python
for i in range(3):
    for j in range(3):
        print(i, j)


''',
styleSheet: MarkdownStyleSheet(
  p:TextStyle(color: Colors.black,fontSize: 18),
  strong: TextStyle(color: Colors.blue,fontSize: 22,fontWeight: FontWeight.bold),
  h1:TextStyle(fontSize: 28,color:Colors.black,fontWeight: FontWeight.bold),
  h2:TextStyle(fontSize: 24,color:Colors.black,fontWeight: FontWeight.bold),
  
),
              ),
            )
            ),
        ],
      ),
    );
  }

}