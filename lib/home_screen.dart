// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, deprecated_member_use

import 'package:bmi_cal/constant.dart';
import 'package:bmi_cal/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int heightSlider = 120;
  int age = 25;
  int weight = 50;
  Color maleColour = Color(0xff033e66);
  Color femaleColour = Color(0xff033e66);

  void calculateBMI() {
    var heightInMeter = heightSlider / 100;
    var bmi = weight / (heightInMeter * heightInMeter);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ResultScreen(
                  bmiResult: bmi.round(),
                )));
  }

  void selectGender(bool gender) {
    if (gender) {
      setState(() {
        maleColour = selectedColor;
        femaleColour = blueColor;
      });
    } else {
      femaleColour = selectedColor;
      maleColour = blueColor;
    }
  }

  addSubAge(bool ageAdd) {
    if (ageAdd) {
      setState(() {
        age++;
      });
    } else {
      setState(() {
        age--;
      });
    }
  }

  addSubWeight(bool weightAdd) {
    if (weightAdd) {
      setState(() {
        weight++;
      });
    } else {
      setState(() {
        weight--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: darkBlueColour,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: Material(
            elevation: 8,
            shadowColor: Colors.black.withOpacity(0.7),
            child: Container(
              color: darkBlueColour,
              child: SafeArea(
                child: Center(
                  child: Text(
                    "BMI Calculator",
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                  child: Row(
                children: [
                  Expanded(
                      child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectGender(true);
                      });
                    },
                    child: ReusableCard(
                      colour: maleColour,
                      cardChild: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(0, 35, 0, 10),
                            child: FaIcon(FontAwesomeIcons.mars,
                                color: Colors.white, size: 70),
                          ),
                          Text(
                            "Male",
                            style: textStyle,
                          )
                        ],
                      ),
                    ),
                  )),
                  Expanded(
                      child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectGender(false);
                      });
                    },
                    child: ReusableCard(
                      colour: femaleColour,
                      cardChild: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(0, 35, 0, 10),
                            child: FaIcon(FontAwesomeIcons.venus,
                                color: Colors.white, size: 70),
                          ),
                          Text("Female", style: textStyle)
                        ],
                      ),
                    ),
                  )),
                ],
              )),
              Expanded(
                  child: ReusableCard(
                colour: blueColor,
                cardChild: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Text(
                        "Height",
                        style: textStyle,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("$heightSlider", style: numTextStyle),
                        Padding(
                          padding: const EdgeInsets.all(9.0),
                          child: Text("cm", style: numTextStyle),
                        )
                      ],
                    ),
                    Slider(
                      min: 120,
                      max: 200,
                      value: heightSlider.toDouble(),
                      thumbColor: Colors.pink,
                      activeColor: Colors.white,
                      inactiveColor: Colors.white60,
                      onChanged: (double value) {
                        setState(() {
                          heightSlider = value.toInt();
                        });
                      },
                    ),
                  ],
                ),
              )),
              Expanded(
                  child: Row(
                children: [
                  Expanded(
                      child: ReusableCard(
                    colour: blueColor,
                    cardChild: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0, bottom: 0),
                          child: Text(
                            "AGE",
                            style: textStyle,
                          ),
                        ),
                        Text(
                          "$age",
                          style: numTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            RoundButton(
                              icon: Icons.remove,
                              onpressed: () {
                                addSubAge(false);
                              },
                            ),
                            RoundButton(
                              icon: Icons.add,
                              onpressed: () {
                                addSubAge(true);
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  )),
                  Expanded(
                      child: ReusableCard(
                    colour: blueColor,
                    cardChild: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0, bottom: 0),
                          child: Text(
                            "WEIGHT",
                            style: textStyle,
                          ),
                        ),
                        Text(
                          "$weight",
                          style: numTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            RoundButton(
                                icon: Icons.remove,
                                onpressed: () {
                                  addSubWeight(false);
                                }),
                            RoundButton(
                              icon: Icons.add,
                              onpressed: () {
                                addSubWeight(true);
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  )),
                ],
              )),
              GestureDetector(
                onTap: () {
                  calculateBMI();
                },
                child: Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.fromLTRB(30, 10, 30, 0),
                  decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Text(
                      "Calculate",
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2),
                    ),
                  ),
                ),
              )
            ],
          ),
        ));
  }
}

class ReusableCard extends StatelessWidget {
  const ReusableCard(
      {super.key, required this.colour, required this.cardChild});

  final Color colour;
  final Widget cardChild;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: cardChild,
      margin: EdgeInsets.all(10),
      decoration:
          BoxDecoration(color: colour, borderRadius: BorderRadius.circular(10)),
    );
  }
}

class RoundButton extends StatelessWidget {
  const RoundButton({super.key, required this.icon, required this.onpressed});

  final IconData icon;
  final VoidCallback onpressed;
  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: onpressed,
      elevation: 8,
      constraints: BoxConstraints(minWidth: 50, minHeight: 70),
      shape: CircleBorder(),
      fillColor: Colors.white70,
      child: Icon(
        icon,
      ),
    );
  }
}
