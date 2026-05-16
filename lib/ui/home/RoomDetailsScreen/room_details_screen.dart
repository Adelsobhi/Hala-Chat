import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/core/utils/app_colors.dart';
import 'package:hala_chat/model/room.dart';

import '../../../core/utils/app_routes.dart';
import '../../ChatScreen/chat_screen.dart';


class RoomDetailsScreen extends StatelessWidget {
  static String routeName = AppRoutes.RoomDetails;

  final Room room;
  const RoomDetailsScreen({super.key, required this.room});

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.black,

        body: Column(
          children: [

            /// ===== HEADER =====
            Container(
              height: 260.h,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/header.png"),
                  fit: BoxFit.cover,
                ),
              ),

              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(16.w),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Expanded(
                        flex: 2,
                        child: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 8,
                        child: Text(
                          room.title ?? "",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 2,
                        child: const Icon(
                          Icons.more_vert,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// ===== CONTENT =====
            Expanded(
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.only(top: 20.h),

                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),

                child: Padding(
                  padding: EdgeInsets.all(20.w),

                  child: Column(
                    children: [

                      /// 👋 TEXT عربي
                      Text(
                        "مرحباً بك في غرفة الدردشة",
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Text(
                        "انضم إلى ${room.title}",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 25.h),

                      /// ===== IMAGE WITH BORDER =====
                      Container(
                        height: 190.h,
                        width: 190.h,

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color:  AppColors.primaryColor,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),

                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(17),
                          child: Image.asset(
                            getRoomImage(room.categoryId ?? ""),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      SizedBox(height: 25.h),

                      /// DESCRIPTION عربي
                      Text(
                        maxLines: 6,
                        room.description ?? "لا يوجد وصف متاح لهذه الغرفة",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.black54,
                          height: 1.5,
                        ),
                      ),

                      const Spacer(),

                      /// ===== JOIN BUTTON =====
                      SizedBox(
                          width: double.infinity,
                          height: 50.h,

                          child:Container(
                            width: double.infinity,
                            height: 50.h,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xff64E0C0),
                                  Color(0xff3BB79F),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),

                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ChatScreen(room: room),
                                  ),
                                );
                              },

                              child: const Text(
                                "دخول الغرفة",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ===== IMAGE MAPPING =====
  String getRoomImage(String title) {
    switch (title.toLowerCase()) {
      case 'music':
        return 'assets/images/music.png';

      case 'movies':
        return 'assets/images/movies.png';

      case 'sports':
        return 'assets/images/sport.png';

      default:
        return 'assets/images/icon_app.png';
    }
  }
}