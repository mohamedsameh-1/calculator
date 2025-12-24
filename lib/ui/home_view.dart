import 'package:calculator/core/colors/app_colors.dart';
import 'package:calculator/ui/custom_button.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String textOfNum = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.balck,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  textOfNum,
                  // '123',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 46,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      spacing: 15,
                      children: [
                        Row(
                          spacing: 15,
                          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CustomButton(
                              numberOfButton: 'Ac',
                              backGroundColor: AppColors.lightGray,
                              numberColor: AppColors.white,
                              onTap: clearNumberAC,
                            ),
                            CustomButton(
                              numberOfButton: 'x',
                              backGroundColor: AppColors.lightGray,
                              numberColor: AppColors.white,
                              onTap: xBtn,
                            ),
                            CustomButton(
                              numberOfButton: '/',
                              backGroundColor: AppColors.darkBlue,
                              numberColor: AppColors.white,
                              onTap: onOperaterBtn,
                            ),
                          ],
                        ),
                        Row(
                          spacing: 15,

                          children: [
                            CustomButton(
                              numberOfButton: '7',
                              onTap: numberClick,
                            ),
                            CustomButton(
                              numberOfButton: '8',
                              onTap: numberClick,
                            ),
                            CustomButton(
                              numberOfButton: '9',
                              onTap: numberClick,
                            ),
                          ],
                        ),
                        Row(
                          spacing: 15,

                          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CustomButton(
                              numberOfButton: '4',
                              onTap: numberClick,
                            ),
                            CustomButton(
                              numberOfButton: '5',
                              onTap: numberClick,
                            ),
                            CustomButton(
                              numberOfButton: '6',
                              onTap: numberClick,
                            ),
                          ],
                        ),
                        Row(
                          spacing: 15,

                          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CustomButton(
                              numberOfButton: '1',
                              onTap: numberClick,
                            ),
                            CustomButton(
                              numberOfButton: '2',
                              onTap: numberClick,
                            ),
                            CustomButton(
                              numberOfButton: '3',
                              onTap: numberClick,
                            ),
                          ],
                        ),
                        Row(
                          spacing: 15,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CustomButton(
                              numberOfButton: '0',
                              onTap: numberClick,
                            ),
                            CustomButton(
                              numberOfButton: '.',
                              onTap: (String value) {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Column(
                      spacing: 15,
                      children: [
                        CustomButton(
                          numberOfButton: '*',
                          backGroundColor: AppColors.darkBlue,
                          numberColor: AppColors.white,
                          onTap: onOperaterBtn,
                        ),
                        CustomButton(
                          numberOfButton: '-',
                          backGroundColor: AppColors.darkBlue,
                          numberColor: AppColors.white,
                          onTap: onOperaterBtn,
                        ),
                        CustomButton(
                          numberOfButton: '+',
                          backGroundColor: AppColors.darkBlue,
                          numberColor: AppColors.white,
                          onTap: onOperaterBtn,
                        ),
                        CustomButton(
                          numberOfButton: '=',
                          backGroundColor: AppColors.lightBlue,
                          numberColor: AppColors.white,
                          onTap: equalOperator,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void clearNumberAC(String _) {
    textOfNum = '';
    setState(() {});
  }

  void xBtn(String _) {
    if (textOfNum.isNotEmpty) {
      textOfNum = textOfNum.substring(0, textOfNum.length - 1);
    }
    setState(() {});
  }

  void numberClick(String value) {
    textOfNum += value;
    setState(() {});
  }

  String left = '';
  String operator = '';
  void onOperaterBtn(String clickOperator) {
    if (operator.isEmpty) {
      left = textOfNum;
    } else {
      String right = textOfNum;
      left = calNum(left, operator, right);
    }
    operator = clickOperator;
    textOfNum = '';
    setState(() {});
  }

  String calNum(String lhs, String operator, String rhs) {
    double num1 = double.parse(lhs);
    double num2 = double.parse(rhs);
    double res = 0;

    left = textOfNum;
    if (operator == '+') {
      res = num1 + num2;
    } else if (operator == '-') {
      res = num1 - num2;
    } else if (operator == '*') {
      res = num1 * num2;
    } else if (operator == '/') {
      res = num1 / num2;
    }
    return res.toString();
  }

  void equalOperator(String equal) {
    String rhs = textOfNum;
    textOfNum = calNum(left, operator, rhs);
    left = '';
    operator = '';
    setState(() {});
  }
}
