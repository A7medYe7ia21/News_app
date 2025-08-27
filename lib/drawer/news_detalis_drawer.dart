import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_app/app_theme.dart';
import 'package:news_app/home_screen.dart';

class NewsDetalisDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size screenSize = MediaQuery.sizeOf(context);
    return Container(
      width: screenSize.width * 0.7,
      color: AppTheme.black,
      child: Column(
        children: [
          Container(
            height: screenSize.height * 0.2,
            width: double.infinity,
            color: AppTheme.white,
            alignment: Alignment.center,
            child: Text(
              "News App",
              style: textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.black,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).popAndPushNamed(HomeScreen.routeName);
              },
              child: Row(
                children: [
                  SvgPicture.asset("assets/icons/home.svg"),
                  SizedBox(width: 8),
                  Text("Go To Home", style: textTheme.labelLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
