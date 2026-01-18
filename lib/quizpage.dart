import 'package:flutter/material.dart';
import 'mcqdata.dart';
import 'levelpage.dart';
class QuizPageNavigator extends StatelessWidget{
  const QuizPageNavigator({super.key});
  @override
  Widget build(BuildContext context){
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(builder: (_)=>QuizPage());
      },
    );
  }
}
class QuizPage extends StatelessWidget{
  QuizPage({super.key});
 final List<List<MCQDATA>> levels = [
  // -------- LEVEL 1 : Python Basics --------
  [
    MCQDATA(
      question: "What will this print?\nprint(\"Hello Python\")",
      options: [
        "Hello Python",
        "print(\"Hello Python\")",
        "Error",
        "Nothing"
      ],
      correctIndex: 0,
    ),
    MCQDATA(
      question: "Which symbol is used to write a comment in Python?",
      options: ["//", "#", "/* */", "<!-- -->"],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "Beginner bug 🐞 Why does this fail?\nprint(Hello)",
      options: [
        "Missing quotes",
        "Wrong keyword",
        "print is invalid",
        "Hello is reserved"
      ],
      correctIndex: 0,
    ),
    MCQDATA(
      question: "Which one stores text in Python?",
      options: [
        "123",
        "\"123\"",
        "True",
        "None"
      ],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "Choose the correct file extension for Python",
      options: [".java", ".dart", ".py", ".html"],
      correctIndex: 2,
    ),
  ],

  // -------- LEVEL 2 : Variables --------
  [
    MCQDATA(
      question: " Pick the correct variable name",
      options: ["2name", "my-name", "my_name", "class"],
      correctIndex: 2,
    ),
    MCQDATA(
      question: "What does this do?\nx = 5",
      options: [
        "Prints 5",
        "Stores 5 in x",
        "Compares x and 5",
        "Deletes x"
      ],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "Beginner bug 🐞 What is the output?\nx = 3\nx = 7\nprint(x)",
      options: ["3", "7", "x", "Error"],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "Which keyword checks the type of a variable?",
      options: ["type()", "check()", "var()", "isType()"],
      correctIndex: 0,
    ),
    MCQDATA(
      question: " Which line is valid?",
      options: [
        "x = \"Hello\"",
        "x = Hello",
        "int x = 5",
        "x := 5"
      ],
      correctIndex: 0,
    ),
  ],

  // -------- LEVEL 3 : Data Types --------
  [
    MCQDATA(
      question: "Which one is an integer?",
      options: ["3.14", "\"10\"", "10", "True"],
      correctIndex: 2,
    ),
    MCQDATA(
      question: "Beginner bug 🐞 What happens here?\nprint(5 + \"5\")",
      options: [
        "55",
        "10",
        "TypeError",
        "5 5"
      ],
      correctIndex: 2,
    ),
    MCQDATA(
      question: " Which is a boolean?",
      options: ["true", "false", "True", "\"True\""],
      correctIndex: 2,
    ),
    MCQDATA(
      question: "Which function converts text to number?",
      options: ["str()", "int()", "text()", "num()"],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "What is the result?\nprint(type(3.5))",
      options: [
        "int",
        "float",
        "<class 'float'>",
        "number"
      ],
      correctIndex: 2,
    ),
  ],

  // -------- LEVEL 4 : Conditions --------
  [
    MCQDATA(
      question: " Choose the correct comparison",
      options: ["=", "==", "!=", "<>"],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "Beginner bug 🐞 Why is this wrong?\nif x = 5:",
      options: [
        "Missing colon",
        "Wrong operator",
        "Indentation error",
        "x is undefined"
      ],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "Which keyword means \"otherwise\"?",
      options: ["else", "elif", "if", "then"],
      correctIndex: 0,
    ),
    MCQDATA(
      question: "What will this print?\nx = 3\nif x > 5:\n  print(\"Big\")\nelse:\n  print(\"Small\")",
      options: ["Big", "Small", "Nothing", "Error"],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "Duolingo style ✅ Python uses indentation to define?",
      options: ["Variables", "Blocks of code", "Functions only", "Comments"],
      correctIndex: 1,
    ),
  ],

  // -------- LEVEL 5 : Loops --------
  [
    MCQDATA(
      question: "Which loop repeats a fixed number of times?",
      options: ["if", "while", "for", "repeat"],
      correctIndex: 2,
    ),
    MCQDATA(
      question: "Beginner bug 🐞 What does this do?\nfor i in range(3):\n  print(i)",
      options: [
        "Prints 1 2 3",
        "Prints 0 1 2",
        "Prints 0 1 2 3",
        "Error"
      ],
      correctIndex: 1,
    ),
    MCQDATA(
      question: "Duolingo style 🔁 How many times will this run?\nwhile False:",
      options: ["Infinite", "1 time", "0 times", "Error"],
      correctIndex: 2,
    ),
    MCQDATA(
      question: "Which keyword stops a loop immediately?",
      options: ["stop", "exit", "break", "end"],
      correctIndex: 2,
    ),
    MCQDATA(
      question: "Final lesson 🏁 Best way to learn Python?",
      options: [
        "Memorize only",
        "Watch without coding",
        "Practice and debug",
        "Avoid errors"
      ],
      correctIndex: 2,
    ),
  ],
];


  @override
  Widget build(BuildContext context){
    return ListView.builder(
        itemCount: levels.length,
        itemBuilder: (context, index){
          return ListTile(
            title: Text('Level ${index+1}'),
            trailing: Icon(Icons.arrow_forward_sharp),
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => 
                Level(
                  levelNum:index+1,
                  mcqData:levels[index],
                ),
              )
              );
            },
          );
        },
      
    );
  }
}

