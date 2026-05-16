import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/core/utils/app_routes.dart';
import 'package:hala_chat/view_model/home/home_screen_interface.dart';
import 'package:hala_chat/view_model/home/home_screen_view_model.dart';
import 'package:provider/provider.dart';

import '../explore_screen/explore_screen.dart';
import 'my_rooms/my_room_screen.dart';

class HomeScreen extends StatefulWidget {
  static String routeName = AppRoutes.homeRoute;

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    implements HomeScreenInterface {
  int currentIndex = 0;

  HomeScreenViewModel viewModel =
  HomeScreenViewModel();

  @override
  void initState() {
    viewModel.homeScreenInterface = this;
    super.initState();
  }

  /// ===== SCREENS =====
  final List<Widget> screens = [

    MyRoomScreen(),

    ExploreScreen()
  ];

  /// ===== TITLES =====
  final List<String> titles = [
    "غرفي",
    "استكشاف",
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => viewModel,

      child: Directionality(
        textDirection: TextDirection.rtl,

        child: Scaffold(
          backgroundColor: const Color(0xff0F1117),

          /// ===== APP BAR =====
          appBar: AppBar(
            automaticallyImplyLeading: false,

            backgroundColor: const Color(0xff0F1117),

            elevation: 0,

            titleSpacing: 20,

            title: Row(
              children: [

                /// LOGO
                Container(
                  width: 45.w,
                  height: 45.h,

                  decoration: BoxDecoration(
                    color: const Color(0xff1B1E27),

                    borderRadius:
                    BorderRadius.circular(14.r),

                    border: Border.all(
                      color: const Color(0xff64E0C0),
                    ),
                  ),

                  child: Image.asset('assets/images/icon_app.png'),
                ),

                SizedBox(width: 14.w),

                /// TITLE
                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [
                    Text(
                      "هلا شات",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      titles[currentIndex],

                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

              ],
            ),
          ),

          /// ===== BODY =====
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: screens[currentIndex],
          ),

          /// ===== FLOATING BUTTON =====
          floatingActionButton: Container(
            width: 65.w,
            height: 65.h,

            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [
                  Color(0xff64E0C0),
                  Color(0xff3BB79F),
                ],
              ),

              boxShadow: [
                BoxShadow(
                  color: const Color(0xff02ffbe)
                      .withOpacity(0.35),

                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),

            child: FloatingActionButton(
              elevation: 0,

              backgroundColor: Colors.transparent,

              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.addRoomRoute,
                );
              },

              child: Icon(
                Icons.add_rounded,
                color: Colors.black,
                size: 34.sp,
              ),
            ),
          ),

          floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,

          /// ===== BOTTOM NAV BAR =====
          bottomNavigationBar: Container(
            margin: EdgeInsets.only(
              right: 18.w,
              left: 18.w,
              bottom: 18.h,
            ),

            padding: EdgeInsets.symmetric(
              horizontal: 20.w,
              vertical: 12.h,
            ),

            decoration: BoxDecoration(
              color: const Color(0xff1B1E27),

              borderRadius:
              BorderRadius.circular(30.r),

              border: Border.all(
                color: Colors.white10,
              ),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                /// MY ROOMS
                Expanded(
                  child: navItem(
                    icon:
                    Icons.meeting_room_rounded,

                    label: "غرفي",

                    index: 0,
                  ),
                ),

                SizedBox(width: 70.w),

                /// EXPLORE
                Expanded(
                  child: navItem(
                    icon:
                    Icons.explore_rounded,

                    label: "استكشاف",

                    index: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ===== NAV ITEM =====
  Widget navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },

      child: AnimatedContainer(
        duration:
        const Duration(milliseconds: 250),

        padding: EdgeInsets.symmetric(
          horizontal: 14.w,
          vertical: 8.h,
        ),

        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xff64E0C0)
              .withOpacity(0.12)
              : Colors.transparent,

          borderRadius:
          BorderRadius.circular(18.r),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            Icon(
              icon,

              color: isSelected
                  ? const Color(0xff64E0C0)
                  : Colors.grey,

              size: 26.sp,
            ),

            SizedBox(height: 4.h),

            Text(
              label,

              style: TextStyle(
                color: isSelected
                    ? const Color(0xff64E0C0)
                    : Colors.grey,

                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}