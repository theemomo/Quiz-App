import 'package:flutter/material.dart';
import 'package:flutter_basics/models/question_item_model.dart';
import 'package:flutter_basics/widgets/answer_item.dart';

class HomePage extends StatefulWidget {
    const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    int questionIndex=0;
    int myTotalScore=0;
    bool showTotalScore= false;
    int resultedScore = questions.length * 10;
    late int chosenAnswer=-1 ;

    @override
    Widget build(BuildContext context) {
    debugPrint("Total Score: $myTotalScore");
    showTotalScore = myTotalScore >= resultedScore;

    return Scaffold(
        appBar: AppBar(
            title: const Center(
                child: Text(
                    'Quiz App',
                    style: TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                    ),
                ),
            ),
            backgroundColor: Colors.blueGrey,
            // backgroundColor: Colors.amber,
        ),
// ! the question title sections
        body: SafeArea(
            child: Padding( 
                padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16),
                child: Center(
                    child: showTotalScore == false ? Column(
                        // mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            SizedBox(height: 50),
                            Text(
                                questions[questionIndex].title, // QUESTIONS (question_item_model.dart file)
                                style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                                    color: Colors.black87
                                ),
                            ),
                            SizedBox(height: 6.0),

                            Text(
                                "Answer and get points",
                                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                    color: Colors.grey
                                )
                            ),

                            SizedBox(height: 40.0),
// ! the answers section
                            Column( // ANSWERS
                                children: List.generate(questions[questionIndex].availableAnswers.length, 
                                // create list of index questions[questionIndex].availableAnswers.length = 4 in this case
                                    (index) => AnswerItem(
                                        answerMap: questions[questionIndex].availableAnswers[index], 
                                        isAnswerChosen: chosenAnswer == index,
                                        questionIndexChangeCallback: 
                                            () {
                                                setState(() {
                                                    chosenAnswer = index;
                                                });
                                            }
                                        // in each index apply this widget AnswerItem()
                                        // this widget takes the available answers and list them as the buttons
                                    )
                                ),
                            ),
// ! the "Next" button section
                            const Spacer(),
                            SizedBox(
                                height: 60,
                                width: double.infinity,
                                child: ElevatedButton(
                                    onPressed: (){
                                        setState(() {
                                            if(chosenAnswer != -1){
                                                if(questionIndex < questions.length - 1){
                                                questionIndex += 1;
                                                }
                                                if(myTotalScore < questions.length * 10){
                                                    myTotalScore +=10;
                                                    chosenAnswer=-1;
                                                }
                                            }
                                            
                                        });
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blueGrey,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12)
                                        )
                                    ), 
                                    child: Text(
                                        "Next",
                                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                        color: Colors.white
                                        )
                                    ),
                                ),
                            )
                        ],

// ! after answering all questions, show the result
                    ) : Center(
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Padding(
                                        padding: const EdgeInsets.only(top: 20, bottom: 12),
                                        child: const Text(
                                            "Congratulations!",
                                            style: TextStyle(
                                                fontSize: 30,
                                                fontWeight: FontWeight.bold
                                            ),
                                        ),
                                    ),
                        
                                    Text(
                                        "Your Total Score is: $myTotalScore",
                                        style: const TextStyle(
                                            fontSize: 17,
                                        ),
                                    ),
                        
                                    TextButton(
                                        onPressed:() {
                                            setState(() {
                                                questionIndex = 0;
                                                myTotalScore = 0;
                                            });
                                        } , 
                                        child: const Text(
                                            "Reset Quiz",
                                            style: TextStyle(
                                                color: Colors.blueGrey,
                                                fontSize: 15
                                            ),
                                        )
                                    )
                                ],
                            ),
                    ),
                ),
            ),
        ),
        );
    }
}
