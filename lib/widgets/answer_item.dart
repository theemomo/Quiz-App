import 'package:flutter/material.dart';
import 'package:flutter_basics/models/answer_itme_model.dart';

class AnswerItem extends StatelessWidget {
    final AnswerItmeModel answerMap;
    final VoidCallback questionIndexChangeCallback;
    final bool isAnswerChosen;
    const AnswerItem({super.key, required this.answerMap, required this.questionIndexChangeCallback, required this.isAnswerChosen});

    @override
    Widget build(BuildContext context) {
        return Padding(
        padding: const EdgeInsets.only(top: 7, bottom: 7),
        child: SizedBox(
            height: 50,
            width: double.infinity,
            child: InkWell(
                onTap: () {
                    answerMap.onPressed();
                    questionIndexChangeCallback();
                },
                child: DecoratedBox(
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: Colors.grey,
                        ),
                        color:isAnswerChosen ? Colors.blueGrey : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                            children: [
                                Icon(Icons.add, size: 25,color: isAnswerChosen ? Colors.white : Colors.black,),
                                SizedBox(width: 16,),
                                Text(
                                    answerMap.title,
                                    style: TextStyle(
                                        color: isAnswerChosen ? Colors.white :Colors.black87,
                                        fontSize: 14
                                    )
                                )
                            ],
                        ),
                    ),
                ),
            )
            
            
            // child: ElevatedButton(
            //     child: Text(
            //         answerMap.title,
            //         style: TextStyle(
            //             color: Colors.black87,
            //         )
            //     ),
            //     onPressed: () {
            //         answerMap.onPressed();
            //         questionIndexChangeCallback();
            //     }
            // ),
        ),
        );
    }
}
//                