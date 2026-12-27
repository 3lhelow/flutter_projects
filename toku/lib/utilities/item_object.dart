import '../constants/app_images.dart';
import '../constants/app_sounds.dart';
import '../models/item_model.dart';

enum ItemType {
  numbers,
  colors,
  family,
  phrases,
}

class ItemObject {

  ItemObject._();

  static List<ItemModel> getItems(ItemType type) {
    switch (type) {
      case ItemType.numbers:
        return _numbers;
      case ItemType.colors:
        return _colors;
      case ItemType.family:
        return _family;
      case ItemType.phrases:
        return _phrases;
    }
  }

  static final List<ItemModel> _numbers = const [
    ItemModel(
      image: NumbersAssets.numberOne,
      japanName: "ichi",
      englishName: "one",
      sound: NumbersSounds.numberOne,
    ),
    ItemModel(
      image: NumbersAssets.numberTwo,
      japanName: "ni",
      englishName: "two",
      sound: NumbersSounds.numberTwo,
    ),
    ItemModel(
      image: NumbersAssets.numberThree,
      japanName: "san",
      englishName: "three",
      sound: NumbersSounds.numberThree,
    ),
    ItemModel(
      image: NumbersAssets.numberFour,
      japanName: "shi",
      englishName: "four",
      sound: NumbersSounds.numberFour,
    ),
    ItemModel(
      image: NumbersAssets.numberFive,
      japanName: "go",
      englishName: "five",
      sound: NumbersSounds.numberFive,
    ),
    ItemModel(
      image: NumbersAssets.numberSix,
      japanName: "roku",
      englishName: "six",
      sound: NumbersSounds.numberSix,
    ),
    ItemModel(
      image: NumbersAssets.numberSeven,
      japanName: "shichi",
      englishName: "seven",
      sound: NumbersSounds.numberSeven,
    ),
    ItemModel(
      image: NumbersAssets.numberEight,
      japanName: "hachi",
      englishName: "eight",
      sound: NumbersSounds.numberEight,
    ),
    ItemModel(
      image: NumbersAssets.numberNine,
      japanName: "ku",
      englishName: "nine",
      sound: NumbersSounds.numberNine,
    ),
    ItemModel(
      image: NumbersAssets.numberTen,
      japanName: "ju",
      englishName: "ten",
      sound: NumbersSounds.numberTen,
    ),
  ];

  static final List<ItemModel> _colors = const [
    ItemModel(
      image: ColorsAssets.colorBlack,
      japanName: "Burakku",
      englishName: "black",
      sound: ColorsSounds.black,
    ),
    ItemModel(
      image: ColorsAssets.colorBrown,
      japanName: "Chairo",
      englishName: "brown",
      sound: ColorsSounds.brown,
    ),
    ItemModel(
      image: ColorsAssets.colorDustyYellow,
      japanName: "Dasuti ierō",
      englishName: "dusty yellow",
      sound: ColorsSounds.dustyYellow,
    ),
    ItemModel(
      image: ColorsAssets.colorGray,
      japanName: "Gurē",
      englishName: "gray",
      sound: ColorsSounds.gray,
    ),
    ItemModel(
      image: ColorsAssets.colorGreen,
      japanName: "Midori",
      englishName: "green",
      sound: ColorsSounds.green,
    ),
    ItemModel(
      image: ColorsAssets.colorRed,
      japanName: "Akai",
      englishName: "red",
      sound: ColorsSounds.red,
    ),
    ItemModel(
      image: ColorsAssets.colorWhite,
      japanName: "Shiroi",
      englishName: "white",
      sound: ColorsSounds.white,
    ),
    ItemModel(
      image: ColorsAssets.yellow,
      japanName: "Kiiro",
      englishName: "yellow",
      sound: ColorsSounds.yellow,
    ),
  ];

  static final List<ItemModel> _family = const [
    ItemModel(
      image: FamilyMembersAssets.familyFather,
      japanName: "Chichi",
      englishName: "father",
      sound: FamilyMembersSounds.father,
    ),
    ItemModel(
      image: FamilyMembersAssets.familyMother,
      japanName: "Haha",
      englishName: "mother",
      sound: FamilyMembersSounds.mother,
    ),
    ItemModel(
      image: FamilyMembersAssets.familySon,
      japanName: "Musuko",
      englishName: "son",
      sound: FamilyMembersSounds.son,
    ),
    ItemModel(
      image: FamilyMembersAssets.familyDaughter,
      japanName: "Musume",
      englishName: "daughter",
      sound: FamilyMembersSounds.daughter,
    ),
    ItemModel(
      image: FamilyMembersAssets.familyGrandfather,
      japanName: "Ojīsan",
      englishName: "grand father",
      sound: FamilyMembersSounds.grandFather,
    ),
    ItemModel(
      image: FamilyMembersAssets.familyGrandmother,
      japanName: "Obāsan",
      englishName: "grand mother",
      sound: FamilyMembersSounds.grandMother,
    ),
    ItemModel(
      image: FamilyMembersAssets.familyOlderBrother,
      japanName: "Ani",
      englishName: "older brother",
      sound: FamilyMembersSounds.olderBrother,
    ),
    ItemModel(
      image: FamilyMembersAssets.familyOlderSister,
      japanName: "Ane",
      englishName: "older sister",
      sound: FamilyMembersSounds.olderSister,
    ),
    ItemModel(
      image: FamilyMembersAssets.familyYoungerBrother,
      japanName: "Otōto",
      englishName: "younger brother",
      sound: FamilyMembersSounds.youngerBrother,
    ),
    ItemModel(
      image: FamilyMembersAssets.familyYoungerSister,
      japanName: "Imōto",
      englishName: "younger sister",
      sound: FamilyMembersSounds.youngerSister,
    ),
  ];

  static final List<ItemModel> _phrases = const [
    ItemModel(
      japanName: "Watashi wa anime ga daisuki desu",
      englishName: "i love anime",
      sound: PhrasesSounds.iLoveAnime,
    ),
    ItemModel(
      japanName: "Hai, watashi wa kite imasu",
      englishName: "yes i'm coming",
      sound: PhrasesSounds.yesImComing,
    ),
    ItemModel(
      japanName: "Kimasu ka",
      englishName: "are you coming",
      sound: PhrasesSounds.areYouComing,
    ),
    ItemModel(
      japanName: "Anata no namae wa nan desu ka",
      englishName: "what is your name",
      sound: PhrasesSounds.whatIsYourName,
    ),
    ItemModel(
      japanName: "Watashi wa puroguramingu ga daisuki desu",
      englishName: "i love programming",
      sound: PhrasesSounds.iLoveProgramming,
    ),
    ItemModel(
      japanName: "Go kibun wa ikaga desu ka",
      englishName: "how are you feeling",
      sound: PhrasesSounds.howAreYouFeeling,
    ),
    ItemModel(
      japanName: "Puroguramingu wa kantan desu",
      englishName: "programming is easy",
      sound: PhrasesSounds.programmingIsEasy,
    ),
    ItemModel(
      japanName: "Doko ni iku no",
      englishName: "where are you going",
      sound: PhrasesSounds.whereAreYouGoing,
    ),
    ItemModel(
      japanName: "Chūmon o wasurenaide kudasai",
      englishName: "dont forget to subscribe",
      sound: PhrasesSounds.dontForgetToSubscribe,
    ),
  ];
}