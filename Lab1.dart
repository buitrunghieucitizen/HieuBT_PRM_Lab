// Exercise 1 – Basic Syntax & Data Types
// void main() {
//   int a = 5;
//   double b =5.5 ;
//   String name = "Hiếu";
//   bool isStudent = true;
//
//
//   print ("int $a");
//   print ("double $b");
//   print ("String : Name : $name");
//   print ("boolean : is student : $isStudent");
//
// }


// Exercise 2 – Collections & Operators
// void main() {
//   List<int> numbers = [10, 20, 30, 40, 50];
//
//   int a = numbers[0];
//   int b = numbers[1];
//
//   int sum = a + b;
//   int diff = b - a;
//   bool isEqual = (a == b);
//
//   bool isBothPositive = (a > 0) && (b > 0);
//   String resultMsg = isBothPositive ? "Both are positive" : "At least one is not positive";
//
//   print("Sum (a + b): $sum");
//   print("Difference (b - a): $diff");
//   print("Is 'a' equal to 'b'?: $isEqual");
//   print("Ternary result: $resultMsg");
//
//   Set<int> uniqueNumbers = {1, 2, 3, 3, 4, 4, 5};
//
//   Map<String, String> userMap = {
//     "name": "Hieu",
//     "role": "Developer",
//     "language": "Dart"
//   };
//
//   print("Set (Unique values): $uniqueNumbers");
//   print("Initial Map: $userMap");
//
//   print("List indexing (Element at index 2): ${numbers[2]}");
//   numbers.add(60);
//   numbers.remove(20);
//   print("List after add(60) & remove(20): $numbers");
//
//   uniqueNumbers.add(6);
//   uniqueNumbers.remove(1);
//   print("Set after add(6) & remove(1): $uniqueNumbers");
//
//   print("Map access (Value of 'name'): ${userMap['name']}");
//   userMap['status'] = 'Learning';
//   userMap.remove('language');
//   print("Map after updates: $userMap");
// }

//Exercise 3 – Control Flow & Functions
// void main() {
//   int score = 85;
//   if (score >= 90) {
//     print("Grade: A");
//   } else if (score >= 80) {
//     print("Grade: B");
//   } else if (score >= 50) {
//     print("Grade: C");
//   } else {
//     print("Grade: F");
//   }
//
//   int dayOfWeek = 3;
//   switch (dayOfWeek) {
//     case 1:
//       print("Day: Monday");
//       break;
//     case 2:
//       print("Day: Tuesday");
//       break;
//     case 3:
//       print("Day: Wednesday");
//       break;
//     case 4:
//       print("Day: Thursday");
//       break;
//     case 5:
//       print("Day: Friday");
//       break;
//     default:
//       print("Day: Weekend!");
//   }
//
//   List<String> fruits = ["Apple", "Banana", "Orange"];
//
//   for (int i = 0; i < fruits.length; i++) {
//     print("Index $i: ${fruits[i]}");
//   }
//
//   for (var fruit in fruits) {
//     print("Fruit: $fruit");
//   }
//
//   fruits.forEach((fruit) => print("Fruit from forEach: $fruit"));
//
//   int normalResult = calculateArea(5, 10);
//   print("Result from normal function (Area): $normalResult");
//
//   int arrowResult = square(6);
//   print("Result from arrow function (Square): $arrowResult");
// }
//
// int calculateArea(int width, int height) {
//   return width * height;
// }
//
// int square(int number) => number * number;


//Exercise 4 – Intro to OOP
// class Car {
//   String brand;
//
//   Car(this.brand);
//
//   Car.sportsCar() : brand = "Ferrari";
//
//   void showDetails() {
//     print("This is a $brand car.");
//   }
// }
//
// class ElectricCar extends Car {
//   int batteryLevel;
//
//   ElectricCar(String brand, this.batteryLevel) : super(brand);
//
//   @override
//   void showDetails() {
//     print("This is an electric $brand. Battery: $batteryLevel%");
//   }
// }
//
// void main() {
//   var car1 = Car("Toyota");
//   car1.showDetails();
//
//   var car2 = Car.sportsCar();
//   car2.showDetails();
//
//   var car3 = ElectricCar("Tesla", 85);
//   car3.showDetails();
// }

// Exercise 5 – Async, Future, Null Safety & Streams

import 'dart:async';

void main() async {
  print("Main start");

  await loadData();

  String? nullableName;
  print("Name: ${nullableName ?? 'Guest'}");

  nullableName = "Hieu";
  print("Length: ${nullableName!.length}");

  Stream<int> numberStream = countStream(3);
  await for (int val in numberStream) {
    print("Stream value: $val");
  }

  print("Main end");
}

Future<void> loadData() async {
  print("Loading data...");
  await Future.delayed(Duration(seconds: 2));
  print("Data loaded successfully!");
}

Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}