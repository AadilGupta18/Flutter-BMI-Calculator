// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations

import 'package:bmi_cal/constant.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  final int bmiResult;
  const ResultScreen({super.key, required this.bmiResult});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  var bmiColor = Colors.white;
  var bmiText = "Normal";
  var imageName = "normal";

  @override
  void initState() {
    super.initState();
    updateUi();
  }

  void updateUi() {
    var bmi = widget.bmiResult;
    if (bmi < 19) {
      setState(() {
        bmiColor = Colors.lightBlueAccent;
        bmiText = "Underweight";
        imageName = "underweight";
      });
    } else if (bmi >= 19 && bmi <= 25) {
      setState(() {
        bmiColor = Colors.green;
        bmiText = "Normal";
        imageName = "normal";
      });
    } else if (bmi >= 26 && bmi <= 30) {
      setState(() {
        bmiColor = Colors.yellow;
        bmiText = "OverWeight";
        imageName = "overweight";
      });
    } else if (bmi >= 31 && bmi <= 35) {
      setState(() {
        bmiColor = Colors.orange;
        bmiText = "Obese";
        imageName = "obese";
      });
    } else if (bmi >= 36) {
      setState(() {
        bmiColor = Colors.red;
        bmiText = "Extremely Obese";
        imageName = "extreme";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkBlueColour,
        elevation: 3,
        shadowColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      backgroundColor: darkBlueColour,
      body: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: 200,
            decoration: BoxDecoration(
                color: blueColor,
                borderRadius: BorderRadius.all(Radius.circular(5))),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "Your BMI Value is :- ",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white54),
                ),
                Text(
                  "${widget.bmiResult}",
                  style: numTextStyle,
                ),
                Text(
                  "$bmiText",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: bmiColor),
                )
              ],
            ),
          ),
          Image.asset(
            "images/${imageName}.png",
            height: MediaQuery.of(context).size.height * 0.5,
          ),
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              height: 60,
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.fromLTRB(30, 10, 30, 0),
              decoration: BoxDecoration(
                  color: Colors.pink, borderRadius: BorderRadius.circular(10)),
              child: Center(
                child: Text(
                  "Calculate Again",
                  style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
