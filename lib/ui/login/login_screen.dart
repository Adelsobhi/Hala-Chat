import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/core/utils/app_assets.dart';
import 'package:hala_chat/view_model/login/login_view_model.dart';
import 'package:hala_chat/view_model/register/register_interface.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_routes.dart';
import '../../core/utils/app_styles.dart';
import '../../core/utils/app_validators.dart';
import '../../core/utils/dialog_utils.dart';
import '../../model/my_user.dart';
import '../../providers/user_provider.dart';
import '../../view_model/login/login_interface.dart';
import '../widgets/custom_elevated_button.dart';
import '../widgets/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget  {
  static final String routeName = AppRoutes.loginRoute;


  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen>  implements LoginInterface{
  LoginViewModel viewModel = LoginViewModel();

  @override
  void dispose() {
    viewModel.emailController.dispose();
    viewModel.passwordController.dispose();
    super.dispose();
  }
  @override
  void initState() {
    viewModel.loginInterface=this;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        backgroundColor: const Color(0xff0F1117),

        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
            ),

            child: Form(
              key: viewModel.formKey,

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.center,

                children: [
                  SizedBox(height: 80.h),

                  /// Logo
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

                    child: Image.asset(AppAssets.iconApp),
                  ),

                  SizedBox(height: 25.h),

                  /// Title
                  Text(
                    "تسجيل الدخول",

                    style:
                    AppStyles.medium24Category,
                  ),

                  SizedBox(height: 10.h),

                  /// Subtitle
                  Text(
                    "سجل دخولك واستمتع بالدردشة\nمع أصدقائك بكل سهولة",

                    textAlign: TextAlign.center,

                    style: AppStyles
                        .medium14Category
                        .copyWith(
                      color: Colors.grey.shade400,
                    ),
                  ),

                  SizedBox(height: 40.h),

                  /// Email
                  CustomTextFormField(
                    controller: viewModel.emailController,

                    hintText: "البريد الإلكتروني",

                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: Color(0xff64E0C0),
                    ),

                    validator:
                    AppValidators.validateEmail,

                    keyboardType:
                    TextInputType.emailAddress,

                    isPassword: false,
                    isObscureText: false,
                  ),

                  SizedBox(height: 18.h),

                  /// Password
                  CustomTextFormField(
                    controller: viewModel.passwordController,

                    hintText: "كلمة المرور",

                    prefixIcon: const Icon(
                      Icons.lock_outline_rounded,
                      color: Color(0xff64E0C0),
                    ),

                    validator:
                    AppValidators.validatePassword,

                    keyboardType:
                    TextInputType.visiblePassword,

                    isPassword: true,
                    isObscureText: true,
                  ),

                  SizedBox(height: 12.h),

                  /// Forgot Password
                  Align(
                    alignment: Alignment.centerLeft,

                    child: TextButton(
                      onPressed: () {},

                      child: const Text(
                        "نسيت كلمة المرور؟",

                        style: TextStyle(
                          color:
                          Color(0xff64E0C0),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  /// Login Button
                  CustomElevatedButton(
                    text: "تسجيل الدخول",

                    onPressed: viewModel.login,
                  ),

                  SizedBox(height: 28.h),

                  /// Divider
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color:
                          Colors.grey.shade800,
                        ),
                      ),

                      Padding(
                        padding:
                        EdgeInsets.symmetric(
                          horizontal: 12.w,
                        ),

                        child: Text(
                          "أو",

                          style: TextStyle(
                            color:
                            Colors.grey.shade500,
                          ),
                        ),
                      ),

                      Expanded(
                        child: Divider(
                          color:
                          Colors.grey.shade800,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 28.h),

                  /// Create Account
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: [
                      Text(
                        "ليس لديك حساب؟",

                        style: TextStyle(
                          color:
                          Colors.grey.shade400,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes
                                .registerRoute,
                          );
                        },

                        child: const Text(
                          "إنشاء حساب",

                          style: TextStyle(
                            color:
                            Color(0xff64E0C0),

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30.h),
                ],
              ),
            ),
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
    );
  }

  @override
  void showMessage({required String message, String? title, String? posActionName, Function? posAction, String? negActionName, Function? negAction}) {
    DialogUtils.showMessage(context: context, message: message, title: title, posActionName: posActionName, posAction: posAction, negActionName: negActionName, negAction: negAction);
  }

  @override
  void navigateToHome(MyUser user) {
    var userProvider=Provider.of<UserProvider>(context,listen: false);
    userProvider.user=user;

    Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);

  }
}