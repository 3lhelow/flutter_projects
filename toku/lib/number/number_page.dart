import 'package:flutter/material.dart';
import 'package:toku/number/widgets/item.dart';

import '../constants/app_images.dart';
import '../constants/app_sounds.dart';
import 'models/number.dart';

class NumberPage extends StatelessWidget {
  final List<Number> numbers = const [
    Number(
      image: NumbersAssets.numberOne,
      japanName: "ichi",
      englishName: "one",
      sound: NumbersSounds.numberOne,
    ),
    Number(
      image: NumbersAssets.numberTwo,
      japanName: "ni",
      englishName: "two",
      sound: NumbersSounds.numberTwo,
    ),
    Number(
      image: NumbersAssets.numberThree,
      japanName: "san",
      englishName: "three",
      sound: NumbersSounds.numberThree,
    ),
    Number(
      image: NumbersAssets.numberFour,
      japanName: "shi",
      englishName: "four",
      sound: NumbersSounds.numberFour,
    ),
    Number(
      image: NumbersAssets.numberFive,
      japanName: "go",
      englishName: "five",
      sound: NumbersSounds.numberFive,
    ),
    Number(
      image: NumbersAssets.numberSix,
      japanName: "roku",
      englishName: "six",
      sound: NumbersSounds.numberSix,
    ),
    Number(
      image: NumbersAssets.numberSeven,
      japanName: "shichi",
      englishName: "seven",
      sound: NumbersSounds.numberSeven,
    ),
    Number(
      image: NumbersAssets.numberEight,
      japanName: "hachi",
      englishName: "eight",
      sound: NumbersSounds.numberEight,
    ),
    Number(
      image: NumbersAssets.numberNine,
      japanName: "ku",
      englishName: "nine",
      sound: NumbersSounds.numberNine,
    ),
    Number(
      image: NumbersAssets.numberTen,
      japanName: "ju",
      englishName: "ten",
      sound: NumbersSounds.numberTen,
    ),
  ];

  const NumberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back_ios),
          color: Colors.white,
        ),
        title: Text("Number", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xff46322B),
      ),

      body: ListView.separated(
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return Item(number: numbers[index]);
        },
        separatorBuilder: (BuildContext context, int index) {
          return const Divider(
            height: 1,
            thickness: 1,
            color: Colors.grey,
            indent: 100,
          );
        },
      ),
    );
  }
}
