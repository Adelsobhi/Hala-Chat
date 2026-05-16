import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/model/room.dart';

import '../../../database/databaseUtils.dart';
import '../RoomDetailsScreen/room_details_screen.dart';

class MyRoomScreen extends StatelessWidget {
  const MyRoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Room>>(
      stream:Databaseutils.readRoomFromFireStore(),

      builder: (context, snapshot) {

        /// ===== LOADING =====
        if (snapshot.connectionState ==
            ConnectionState.waiting) {

          EasyLoading.show(
            maskType: EasyLoadingMaskType.black,
            dismissOnTap: false,
          );

          return const SizedBox();
        } else {
          EasyLoading.dismiss();
        }

        /// ===== ERROR =====
        if (snapshot.hasError) {
          EasyLoading.dismiss();

          return Center(
            child: Text(
              "حدث خطأ",

              style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
              ),
            ),
          );
        }

        /// ===== EMPTY =====
        if (!snapshot.hasData ||
            snapshot.data!.docs.isEmpty) {

          EasyLoading.dismiss();

          return Center(
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                Icon(
                  Icons.meeting_room_outlined,
                  size: 80.sp,
                  color: Colors.white24,
                ),

                SizedBox(height: 14.h),

                Text(
                  "لا توجد غرف حالياً",

                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }

        EasyLoading.dismiss();

        var rooms = snapshot.data!.docs;

        /// ===== LIST =====
        return ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: 18.w,
            vertical: 20.h,
          ),

          itemCount: rooms.length,

          separatorBuilder: (_, __) =>
              SizedBox(height: 16.h),

          itemBuilder: (context, index) {

            Room room = rooms[index].data();

            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RoomDetailsScreen(
                      room: room,
                    ),
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.all(16.w),

                decoration: BoxDecoration(
                  color: const Color(0xff1B1E27),

                  borderRadius:
                  BorderRadius.circular(22.r),

                  border: Border.all(
                    color: Colors.white10,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    /// ROOM ICON
                    Container(
                      width: 80.w,
                      height: 80.h,

                      decoration: BoxDecoration(
                        color: const Color(0xff0F1117),

                        borderRadius:
                        BorderRadius.circular(18.r),

                        border: Border.all(
                          color: const Color(0xff64E0C0),
                        ),
                      ),

                      child:
                      Image.asset(
                        getRoomImage(room.categoryId ),
                        fit: BoxFit.fill,
                      )
                    ),

                    SizedBox(width: 14.w),

                    /// ROOM INFO
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          /// NAME
                          Text(
                            room.title ?? "",

                            maxLines: 1,
                            overflow:
                            TextOverflow.ellipsis,

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 6.h),

                          /// DESCRIPTION
                          Text(
                            room.description ?? "",

                            maxLines: 2,
                            overflow:
                            TextOverflow.ellipsis,

                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 13.sp,
                            ),
                          ),

                          SizedBox(height: 10.h),

                          /// CATEGORY
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 5.h,
                            ),

                            decoration: BoxDecoration(
                              color: const Color(0xff64E0C0)
                                  .withOpacity(0.12),

                              borderRadius:
                              BorderRadius.circular(30.r),
                            ),

                            child: Text(
                              room.categoryId ?? "",

                              style: TextStyle(
                                color: const Color(0xff64E0C0),
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white38,
                      size: 18.sp,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
  String getRoomImage(String title) {
    switch (title) {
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