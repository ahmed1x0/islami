import 'package:flutter/material.dart';
import '../core/assets/assets_islami.dart';
import '../core/color/app_color.dart';
import '../core/styles/app_style.dart';
import '../widget/widget_buldDot.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  int currentIndex = 0;

  final List<String> images = [
    AssetsIslami.screen_1,
    AssetsIslami.screen_2,
    AssetsIslami.screen_3,
    AssetsIslami.screen_4,
    AssetsIslami.screen_5,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.light_black,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(AssetsIslami.up_screen_photo,),
                Container(
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  child: Image.asset(images[currentIndex]),
                ),
                const SizedBox(height: 80,),
                Text(
                  "Welcome To Islami",
                  style: AppStyle.fount24BoldGold,
                ),
                const SizedBox(height: 80,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (currentIndex > 0) {
                            setState(() {
                              currentIndex--;
                            });
                          }
                        },
                        child: Text("Back", style: AppStyle.fount16BoldGold,),
                      ),
                      Row(
                        children: List.generate(images.length, (index) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                currentIndex = index;
                              });
                            },
                            child: buildDot(index == currentIndex),
                          );
                        }),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (currentIndex < images.length - 1) {
                            setState(() {
                              currentIndex++;
                            });
                          }
                        },
                        child: Text("Next", style: AppStyle.fount16BoldGold,),
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
      ),
    );
  }
}