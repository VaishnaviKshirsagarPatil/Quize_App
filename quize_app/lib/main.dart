import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuizeApp(),
    );
  }
}

class QuizeApp extends StatefulWidget {
  const QuizeApp({super.key});

  @override
  State createState() => _QuizeAppState();
}

class _QuizeAppState extends State {
  List<Map> allQuestions = [
    {
     "Question": "Q.1.Which device is used to print documents?",
      "Option": ["1. Scanner", "2. Printer", "3. Monitor", "4. Mouse"],
      "CorrectAnswer": 1
    },
    {
       "Question": "Q.2.What is the brain of the computer?",
        "Option": ["1.Monitor", "2.Mouse", "3.CPU", "4.Keyboard"],
        "CorrectAnswer": 2
    },
    {
      "Question": "Q.3.What does RAM stand for?",
       "Option": ["1.Read Access Memory", "2.Random Access Memory", "3.Run Access Memory", "4.Real Access Mode"],
      "CorrectAnswer": 1
    },
    {
      "Question": "Q.4.Which of the following is not a hardware component?",
       "Option": ["1.Mouse", "2.Operating System", "3.Monitor", "4.Keyboard"],
      "CorrectAnswer": 1
    },
    {
      "Question": "Q.5.What type of device is a USB drive?",
     "Option": ["1. Input Device", "2. Output Device", "3. Storage Device", "4. Network Device"],
     "CorrectAnswer": 2
    },
  ];

  int currentQuestionIndex = 0;
  int selectedAnswerIndex = -1;
  bool isQuestionPage = true;
  int score = 0;

  WidgetStatePropertyAll<Color?> checkAnswer(int answerIndex) {
    if (selectedAnswerIndex != -1) {
      if (answerIndex == allQuestions[currentQuestionIndex]['CorrectAnswer']) {
        return WidgetStatePropertyAll(Colors.green);
      } else if (selectedAnswerIndex == answerIndex) {
        return WidgetStatePropertyAll(Colors.red);
      } else {
        return WidgetStatePropertyAll(null);
      }
    } else {
      return WidgetStatePropertyAll(null);
    }
  }

  void selectAnswer(int index) {
    if (selectedAnswerIndex == -1) {
      selectedAnswerIndex = index;
      if (selectedAnswerIndex ==
          allQuestions[currentQuestionIndex]['CorrectAnswer']) {
        score++;
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return QuizeApp();
  }

  Scaffold QuizeApp() {
    if (isQuestionPage == true) {
      return Scaffold(
       backgroundColor: const Color.fromARGB(255, 238, 199, 212),
        appBar: AppBar(
          title: Text(
            "Quize App",
            style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.w500),
          ),
          backgroundColor: Colors.pink.shade800,
          centerTitle: true,
        ),
        body: 
        Column(         
           children: [
            SizedBox(height: 50),
            Row(
              children: [
                const SizedBox(width: 140),
                Text(
                  "Question: ${currentQuestionIndex + 1}/${allQuestions.length}",
                  style: TextStyle(
                      fontSize: 27,
                      color: Colors.black,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          const SizedBox(height: 20),
            Container(
               height: 100,
               width: 400,
               alignment: Alignment.center,
                decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.pinkAccent,width: 3),
              color: Color.fromARGB(255, 255, 228, 238),  
              ),
              child: SizedBox(
                height: 70,
               width: 320,
                child: Text(
                  allQuestions[currentQuestionIndex]['Question'],
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 23,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Container(
              width: 350,
               padding: const EdgeInsets.all(20),
               decoration: BoxDecoration(
               color: Color.fromARGB(255, 255, 228, 238),
              borderRadius: BorderRadius.circular(20),
               border: Border.all(color: Colors.pinkAccent, width: 3),),
              child: Column(
                children: [
                  SizedBox(
                    width: 300,
                    height: 70,
                    child: ElevatedButton(
                      style: ButtonStyle(backgroundColor: checkAnswer(0),
                         side: WidgetStatePropertyAll(
                         const BorderSide(color: Colors.black, width: 2), 
                         // Border color & width
                       ),
                     ),  
                      onPressed: () => selectAnswer(0),
                      child: Text(
                        allQuestions[currentQuestionIndex]['Option'][0],
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            //const SizedBox(height: 10),
            Container(
               width: 350,
                   padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                     color: Color.fromARGB(255, 255, 228, 238),
                       borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.pinkAccent, width: 3),
                    ),
              child: SizedBox(
                width: 300,
                height: 70,
                child: ElevatedButton(
                  style: ButtonStyle(backgroundColor: checkAnswer(1),
                  side: WidgetStatePropertyAll(
                     const BorderSide(color: Colors.black, width: 2), 
                     // Border color & width
                   ),
                   ), 
                  onPressed: () => selectAnswer(1),
                  child: Text(
                    allQuestions[currentQuestionIndex]['Option'][1],
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,color: Colors.black),
                  ),
                ),
              ),
            ),
          //  const SizedBox(height: 10),
            Container(
               width: 350,
                   padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                     color: Color.fromARGB(255, 255, 228, 238),
                       borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.pinkAccent, width: 3),
                    ),
              child: SizedBox(
                width: 300,
                height: 70,
                child: ElevatedButton(
                  style: ButtonStyle(backgroundColor: checkAnswer(2),
                  side: WidgetStatePropertyAll(
                     const BorderSide(color: Colors.black, width: 2), 
                     // Border color & width
                   ),),
                  onPressed: () => selectAnswer(2),
                  child: Text(
                    allQuestions[currentQuestionIndex]['Option'][2],
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,color: Colors.black),
                  ),
                ),
              ),
            ),
            //const SizedBox(height: 10),
            Container(
               width: 350,
                   padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                     color: Color.fromARGB(255, 255, 228, 238),  
                       borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.pinkAccent, width: 3),
                      
                    ),
              child: SizedBox(
                width: 300,
                height: 70,
                child: ElevatedButton(
                  style: ButtonStyle(backgroundColor: checkAnswer(3),
                  side: WidgetStatePropertyAll(
                     const BorderSide(color: Colors.black, width: 2), 
                   ),
                   ),
                  onPressed: () => selectAnswer(3),
                  child: Text(
                    allQuestions[currentQuestionIndex]['Option'][3],
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,color: Colors.black),
                  ),
                ),
              ),
            ),
          ],
        ),

        floatingActionButton: Padding(
          padding: const EdgeInsets.only(left: 20,bottom: 40,),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: 60,
                width: 80,
                child: FloatingActionButton(
                  onPressed: () {
                    if (selectedAnswerIndex != -1) {
                      if (currentQuestionIndex < allQuestions.length - 1) {
                        currentQuestionIndex--;
                        selectedAnswerIndex = -1;
                      } else {
                        isQuestionPage = false;
                      }
                      setState(() {});
                    }else{
                       ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: 
                  Text("Please select your Answer...!",style: TextStyle(fontSize: 25,color: Colors.black),
                  ),
                   backgroundColor: const Color.fromARGB(255, 194, 133, 155),)
                );
                    }
                  },
                  backgroundColor: Colors.pink.shade800,
                  child: const Icon(
                    Icons.arrow_back,color: Colors.black, size: 35,
                  ),
                  
                ),
                
              ),
              SizedBox(width: 40,),
              SizedBox(
                height: 60,
                width: 80,
                child: FloatingActionButton(
                  onPressed: () {
                    if (selectedAnswerIndex != -1) {
                      if (currentQuestionIndex < allQuestions.length - 1) {
                        currentQuestionIndex++;
                        selectedAnswerIndex = -1;
                      } else {
                        isQuestionPage = false;
                      }
                      setState(() {});
                    }else{
                       ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: 
                  Text("Please select your Answer...!",style: TextStyle(fontSize: 25,color: Colors.black),
                  ),
                  backgroundColor: const Color.fromARGB(255, 194, 133, 155),)
                );
                    }
                  },
                  backgroundColor: Colors.pink.shade800,
                  child: const Text(
                    "Next",
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                  
                ),
                
              ),
            ],
          ),
        ),
        
      );
    } else {
      return Scaffold(
           backgroundColor: const Color.fromARGB(255, 238, 199, 212),
        appBar: AppBar(
          backgroundColor: Colors.pink.shade800,
          centerTitle: true,
          title: Text("Result Screen", style: TextStyle(fontSize: 30,fontWeight: FontWeight.w500)),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             Image.network(
               "https://tse3.mm.bing.net/th/id/OIP.ch7RvQK0L9ltH-FjYwShQQHaE7?pid=Api&P=0&h=180",
               width: 500, 
               height: 400, 
                fit: BoxFit.cover, 
               ),
                const SizedBox(height: 30),
                Text("-----Congratulations-----",style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.w500
                ),),
                const SizedBox(height: 20),
              Container(
                height: 70,
                width: 250,
                alignment: Alignment.center,
                 decoration: BoxDecoration(
                 color: const Color.fromARGB(255, 240, 135, 182),
                  border: Border.all(  color: Colors.black,width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "Your Score is: $score/${allQuestions.length}",
                  style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              const SizedBox(height: 30), 
              ElevatedButton(
                onPressed: () {
                    currentQuestionIndex = 0;
                    selectedAnswerIndex = -1;
                    score = 0;
                    isQuestionPage = true;
                  setState(() {      
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink.shade800,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text(
                  "Restart Quiz",
                  style: TextStyle(fontSize: 20, color: Colors.black,fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
