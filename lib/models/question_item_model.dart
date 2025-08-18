import 'package:flutter_basics/models/answer_itme_model.dart';
import 'package:flutter/material.dart';

class QuestionItemModel {
    final String title;
    final List<AnswerItmeModel> availableAnswers;
    QuestionItemModel({required this.title, required this.availableAnswers});
}

List<QuestionItemModel> questions=[
    QuestionItemModel(
        title: 'What is your favorite sport?', 
        availableAnswers: [
            AnswerItmeModel(
                title: "Football", 
                onPressed:()=> debugPrint("Football selected")),

            AnswerItmeModel(
                title: "Basketball", 
                onPressed: () => debugPrint("Basketball selected")),

            AnswerItmeModel(
                title: "Tennis", 
                onPressed: () => debugPrint("Tennis selected")),

            AnswerItmeModel(
                title: "Karate", 
                onPressed: () => debugPrint("Karate selected"))
    ]),


    QuestionItemModel(
        title: 'What is your favorite color?', 
        availableAnswers: [
            AnswerItmeModel(
                title: "Red", 
                onPressed:()=> debugPrint("Red selected")),

            AnswerItmeModel(
                title: "Blue", 
                onPressed: () => debugPrint("Blue selected")),

            AnswerItmeModel(
                title: "Green", 
                onPressed: () => debugPrint("Green selected")),

            AnswerItmeModel(
                title: "Orange", 
                onPressed: () => debugPrint("Orange selected"))
]),


    QuestionItemModel(
        title: 'What is your favorite animal?', 
        availableAnswers: [
            AnswerItmeModel(
                title: "Dog", 
                onPressed:()=> debugPrint("Dog selected")),

            AnswerItmeModel(
                title: "Cat", 
                onPressed: () => debugPrint("Cat selected")),

            AnswerItmeModel(
                title: "Horse", 
                onPressed: () => debugPrint("Horse selected")),

            AnswerItmeModel(
                title: "Lion", 
                onPressed: () => debugPrint("Lion selected"))
]),


    QuestionItemModel(
        title: 'What is your favorite movie?', 
        availableAnswers: [
            AnswerItmeModel(
                title: "Jhon Wick", 
                onPressed:()=> debugPrint("Jhon Wick selected")),

            AnswerItmeModel(
                title: "The Terminator", 
                onPressed: () => debugPrint("The Terminator selected")),

            AnswerItmeModel(
                title: "Avengers End Game", 
                onPressed: () => debugPrint("Avengers End Game selected")),

            AnswerItmeModel(
                title: "Quiet Place", 
                onPressed: () => debugPrint("Quiet Place selected"))
])
];