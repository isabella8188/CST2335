import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
//
class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
  return MaterialApp(
  debugShowCheckedModeBanner: false,
  home: const CategoriesPage(),
  );
  }
  }

  class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});


  Widget buildCenterTextCircle(String label, String assetPath) {
  return Stack(
  alignment: Alignment.center,
  children: [
  CircleAvatar(
  backgroundImage: AssetImage(assetPath),
  radius: 55,
  ),
  Text(
  label,
  style: const TextStyle(
  color: Colors.white,
  fontWeight: FontWeight.bold,
  fontSize: 16,
  shadows: [
  Shadow(
  blurRadius: 4,
  color: Colors.black,
  offset: Offset(1, 1),
  )
  ],
  ),
  ),
  ],
  );
  }



  Widget buildBottomTextCircle(String label, String assetPath) {
  return Stack(
  alignment: Alignment.bottomCenter,
  children: [
  CircleAvatar(
  backgroundImage: AssetImage(assetPath),
  radius: 55,
  ),
  Container(
  margin: const EdgeInsets.only(bottom: 8),
  child: Text(
  label,
  textAlign: TextAlign.center,
  style: const TextStyle(
  color: Colors.white,
  fontWeight: FontWeight.bold,
  fontSize: 14,
  shadows: [
  Shadow(
  blurRadius: 4,
  color: Colors.black,
  offset: Offset(1, 1),
  )
  ],
  ),
  ),
  ),
  ],
  );
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  body: SingleChildScrollView(
  padding: const EdgeInsets.all(16),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

  const SizedBox(height: 20),
  const Center(
  child: Text(
  "BROWSE CATEGORIES",
  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
  ),
  ),
    const Align(
      alignment: Alignment.centerLeft,
      child: Text(
        "Not sure about exactly which recipe you're looking for? Do search,or dive into our popular categories",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

  const SizedBox(height: 30),
  const Text  (
  "By Meat",
  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
  ),

  const SizedBox(height: 10),

  Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
  buildCenterTextCircle("Beef", "assets/images/beef.png"),
  buildCenterTextCircle("Chicken", "assets/images/chicken.png"),
  buildCenterTextCircle("Pork", "assets/images/pork.png"),
  buildCenterTextCircle("Seafood", "assets/images/seafood.png"),
  ],
  ),

  const SizedBox(height: 40),
  const Text(
  "By Course",
  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
  ),
  const SizedBox(height: 10),

  Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
  buildBottomTextCircle("Main Dishes", "assets/images/main_dishes.png"),
  buildBottomTextCircle("Salad Recipes", "assets/images/salads.png"),
  buildBottomTextCircle("Side Dishes", "assets/images/side_dishes.png"),
  buildBottomTextCircle("Crockpot", "assets/images/crockpot.png"),
  ],
  ),

  const SizedBox(height: 40),
  const Text(
  "By Dessert",
  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
  ),
  const SizedBox(height: 10),

  Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
  buildBottomTextCircle("Ice Cream", "assets/images/ice_cream.png"),
  buildBottomTextCircle("Brownies", "assets/images/brownies.png"),
  buildBottomTextCircle("Pies", "assets/images/pie.png"),
  buildBottomTextCircle("Cookies", "assets/images/cookies.png"),
  ],
  ),

  const SizedBox(height: 40),
  ],
  ),
  ),
  );
  }
  }