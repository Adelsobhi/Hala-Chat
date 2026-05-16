import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/core/utils/app_styles.dart';
import 'package:hala_chat/model/room.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_routes.dart';
import '../../core/utils/dialog_utils.dart';
import '../../model/category.dart';
import '../../view_model/Add_room/add_room_interface.dart';
import '../../view_model/Add_room/add_room_view_model.dart';
import '../widgets/custom_elevated_button.dart';

class AddRoom extends StatefulWidget {
  static String routeName = "add_room";

  const AddRoom({super.key});

  @override
  State<AddRoom> createState() => _AddRoomState();
}

class _AddRoomState extends State<AddRoom>
    implements AddRoomInterface {
  AddRoomViewModel viewModel = AddRoomViewModel();
  var categoryList= Category.getCategory();



  @override
  void initState() {
    viewModel.addRoomInterface = this;
    super.initState();
    viewModel.selectedItem=categoryList[0];
  }

  @override
  void dispose() {
    viewModel.roomNameController.dispose();
    viewModel.descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => viewModel,

      child: Directionality(
        textDirection: TextDirection.rtl,

        child: Scaffold(
          backgroundColor: const Color(0xff0F1117),

          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),

              child: Form(
                key: viewModel.formKey,

                autovalidateMode:
                AutovalidateMode.onUserInteraction,

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.center,

                  children: [

                    /// ===== BACK BUTTON =====
                    Align(
                      alignment: Alignment.topRight,

                      child: Container(
                        margin: EdgeInsets.only(top: 10.h),

                        decoration: BoxDecoration(
                          color: const Color(0xff1B1E27),

                          borderRadius:
                          BorderRadius.circular(40.r),

                          border: Border.all(
                            color: const Color(0xff64E0C0),
                          ),
                        ),

                        child: IconButton(
                          onPressed: () =>
                              Navigator.pop(context),

                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Color(0xff64E0C0),
                            size: 18,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 30.h),

                    /// ===== ICON =====
                    Container(
                      width: 90.w,
                      height: 90.h,

                      decoration: BoxDecoration(
                        color: const Color(0xff1B1E27),

                        borderRadius:
                        BorderRadius.circular(25.r),

                        border: Border.all(
                          color: const Color(0xff64E0C0),
                          width: 2,
                        ),
                      ),

                      child: const Icon(
                        Icons.group_rounded,
                        color: Color(0xff64E0C0),
                        size: 40,
                      ),
                    ),

                    SizedBox(height: 20.h),

                    /// ===== TITLE =====
                    Text(
                      "إنشاء غرفة جديدة",

                      style:
                      AppStyles.medium24Category
                          .copyWith(
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 8.h),

                    /// ===== SUBTITLE =====
                    Text(
                      "ابدأ غرفة وشارك الدردشة مع أصدقائك",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14.sp,
                      ),
                    ),

                    SizedBox(height: 40.h),

                    /// ===== FORM CONTAINER =====
                    Container(
                      padding: EdgeInsets.all(18.w),

                      decoration: BoxDecoration(
                        color: const Color(0xff1B1E27),

                        borderRadius:
                        BorderRadius.circular(20.r),

                        border: Border.all(
                          color: Colors.grey.shade800,
                        ),
                      ),

                      child: Column(
                        children: [

                          /// ROOM NAME
                          _field(
                            controller:
                            viewModel.roomNameController,

                            hint: "اسم الغرفة",

                            icon: Icons
                                .meeting_room_outlined,

                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty) {
                                return "ادخل اسم الغرفة";
                              }

                              if (value.trim().length < 3) {
                                return "الاسم قصير جدا";
                              }

                              return null;
                            },
                          ),

                          SizedBox(height: 18.h),

                          /// ===== TYPE DROPDOWN =====
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12.w),

                            decoration: BoxDecoration(
                              color:
                              const Color(0xff0F1117),

                              borderRadius:
                              BorderRadius.circular(
                                  12.r),

                              border: Border.all(
                                color:
                                Colors.grey.shade800,
                              ),
                            ),

                            child:
                            DropdownButtonHideUnderline(
                              child:
                              DropdownButton<Category>(
                                isExpanded: true,
                                dropdownColor: const Color(0xff1B1E27),

                                hint: const Text(
                                  "نوع الغرفة",
                                  style: TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                value: viewModel.selectedItem,

                                items: categoryList.map((category) {
                                  return DropdownMenuItem<Category>(
                                    value: category,



                                    child: Row(
                                      children: [
                                        SizedBox(width: 10.w),

                                        /// IMAGE
                                        Image.asset(
                                          category.image,
                                          width: 30.w,
                                          height: 30.h,
                                          fit: BoxFit.fill,
                                        ),

                                        SizedBox(width: 20.w),

                                        /// TITLE
                                        Text(
                                          category.title,

                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),

                                onChanged: (value) {
                                  if (value == null) {
                                    return;
                                  }
                                  setState(() {
                                    viewModel.selectedItem = value;
                                  });
                                },
                              ),
                            ),
                          ),

                          SizedBox(height: 18.h),

                          /// DESCRIPTION
                          _field(
                            controller:
                            viewModel.descriptionController,

                            hint: "وصف الغرفة",

                            icon: Icons
                                .description_outlined,

                            maxLines: 3,

                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty) {
                                return "ادخل وصف الغرفة";
                              }

                              if (value.trim().length < 5) {
                                return "الوصف قصير جدا";
                              }

                              return null;
                            },
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 35.h),

                    /// ===== CREATE BUTTON =====
                    CustomElevatedButton(
                      text: "إنشاء الغرفة",
                      onPressed: () {
                        viewModel.addRoom();
                      },
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ===== CUSTOM FIELD =====
  Widget _field({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,

      validator: validator,

      autovalidateMode:
      AutovalidateMode.onUserInteraction,

      maxLines: maxLines,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(
          color: Colors.white38,
        ),

        errorStyle: TextStyle(
          fontSize: 12.sp,
        ),

        prefixIcon: Icon(
          icon,
          color: const Color(0xff64E0C0),
        ),

        filled: true,
        fillColor: const Color(0xff0F1117),

        enabledBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12.r),

          borderSide: BorderSide(
            color: Colors.grey.shade800,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12.r),

          borderSide: const BorderSide(
            color: Color(0xff64E0C0),
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12.r),

          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12.r),

          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
      ),
    );
  }

  @override
  void hideLoading() {
    EasyLoading.dismiss();

  }



  @override
  void showLoading() {
    EasyLoading.show(
      maskType: EasyLoadingMaskType.black,
      dismissOnTap: false,
    );  }

  @override
  void showMessage({required String message, String? title, String? posActionName, Function? posAction, String? negActionName, Function? negAction}) {
    DialogUtils.showMessage(context: context, message: message, title: title, posActionName: posActionName, posAction: posAction, negActionName: negActionName, negAction: negAction);
  }

  @override
  void navigateToHome() {
    Future.delayed(const Duration(milliseconds: 500), () {
      Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);
    });


  }
}