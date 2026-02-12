import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nusagizi/core/bloc/bottom_navigation_cubit.dart';
import 'package:nusagizi/core/config/assets/app_vectors.dart';
import 'package:nusagizi/features/Home/presentation/pages/Home_page.dart';
import 'package:nusagizi/features/Profile/presentation/pages/Profile_page.dart';
import 'package:nusagizi/features/anthropometry/presentation/pages/height_page.dart';
import 'package:nusagizi/features/nutriscan/presentation/pages/food_detection_page.dart';

class NavigationWrapper extends StatelessWidget {
  NavigationWrapper({super.key});

  final List<Widget> topLevelPages = [
    HomePage(),
    HeightPage(),
    FoodDetectionPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: _mainWrapperBody(context),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                spreadRadius: 1,
                offset: Offset(0, -3),
              ),
            ],
          ),
          clipBehavior: Clip.hardEdge,
          child: _mainWrapperBottomNavBar(context),
        ),
      ),
    );
  }

  BottomAppBar _mainWrapperBottomNavBar(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _bottomAppBarItem(
            context,
            page: 0,
            defaultIcon: AppVectors.homeOff,
            filledIcon: AppVectors.homeOn,
          ),
          _bottomAppBarItem(
            context,
            page: 1,
            defaultIcon: AppVectors.predictionOff,
            filledIcon: AppVectors.predictionOn,
          ),
          _bottomAppBarItem(
            context,
            page: 2,
            defaultIcon: AppVectors.recipeOff,
            filledIcon: AppVectors.recipeOn,
          ),
          _bottomAppBarItem(
            context,
            page: 3,
            defaultIcon: AppVectors.profileOff,
            filledIcon: AppVectors.profileOn,
          ),
        ],
      ),
    );
  }

  Widget _mainWrapperBody(BuildContext context) {
    final int currentIndex = context.watch<BottomNavCubit>().state;
    return IndexedStack(index: currentIndex, children: topLevelPages);
  }

  Widget _bottomAppBarItem(
    BuildContext context, {
    required page,
    required defaultIcon,
    required filledIcon,
  }) {
    // final Color iconColor = context.watch<BottomNavCubit>().state == page
    //     ? Colors.green
    //     : Colors.grey;
    return GestureDetector(
      onTap: () {
        BlocProvider.of<BottomNavCubit>(context).changeSelectedIndex(page);
      },
      child: Container(
        color: Colors.transparent,
        child: SvgPicture.asset(
          context.watch<BottomNavCubit>().state == page
              ? filledIcon
              : defaultIcon,
          width: 30.0,
          height: 30.0,
        ),
      ),
    );
  }
}
