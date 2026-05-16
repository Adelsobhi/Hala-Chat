import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/core/utils/app_assets.dart';
import 'package:hala_chat/view_model/register/register_view_model.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_routes.dart';
import '../../core/utils/app_styles.dart';
import '../../core/utils/app_validators.dart';
import '../../core/utils/dialog_utils.dart';
import '../../view_model/register/register_interface.dart';
import '../widgets/custom_elevated_button.dart';
import '../widgets/custom_text_form_field.dart';

class RegisterScreen extends StatefulWidget {
  static  String routeName = AppRoutes.registerRoute;


  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> implements RegisterInterface{

  RegisterViewModel viewModel = RegisterViewModel();

  @override
  void dispose() {
    viewModel.fullNameController.dispose();
    viewModel.emailController.dispose();
    viewModel.passwordController.dispose();
    viewModel.confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    viewModel.registerInterface = this;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=> viewModel,


      child: Directionality(
        textDirection: TextDirection.rtl,
      
        child: Scaffold(
          backgroundColor:
          const Color(0xff0F1117),
      
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
              ),
      
              child: Form(
                key:viewModel.formKey,
      
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.center,
      
                  children: [
                    SizedBox(height: 60.h),
      
                    /// Logo
                    Container(
                      width: 100.w,
                      height: 100.h,
      
                      decoration: BoxDecoration(
                        color:
                        const Color(0xff1B1E27),
      
                        borderRadius:
                        BorderRadius.circular(
                          25.r,
                        ),
      
                        border: Border.all(
                          color: const Color(
                              0xff64E0C0),
                          width: 2,
                        ),
                      ),
      
                      child: Image.asset(AppAssets.iconApp)
                    ),
      
                    SizedBox(height: 25.h),
      
                    /// Title
                    Text(
                      "إنشاء حساب",
      
                      style:
                      AppStyles.medium24Category,
                    ),
      
                    SizedBox(height: 10.h),
      
                    /// Subtitle
                    Text(
                      "أنشئ حسابك وابدأ تجربة\nدردشة عصرية وآمنة",
      
                      textAlign:
                      TextAlign.center,
      
                      style: AppStyles
                          .medium14Category
                          .copyWith(
                        color:
                        Colors.grey.shade600,
                      ),
                    ),
      
                    SizedBox(height: 40.h),
      
                    /// Full Name
                    CustomTextFormField(
                      controller:
                      viewModel.fullNameController,
      
                      hintText:
                      "الاسم الكامل",
      
                      prefixIcon: const Icon(
                        Icons
                            .person_outline_rounded,
                        color:
                        Color(0xff64E0C0),
                      ),
      
                      validator: AppValidators
                          .validateFullName,
      
                      keyboardType:
                      TextInputType.name,
      
                      isPassword: false,
                      isObscureText: false,
                    ),
      
                    SizedBox(height: 18.h),
      
                    /// Email
                    CustomTextFormField(
                      controller:
                      viewModel.emailController,
      
                      hintText:
                      "البريد الإلكتروني",
      
                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color:
                        Color(0xff64E0C0),
                      ),
      
                      validator: AppValidators
                          .validateEmail,
      
                      keyboardType:
                      TextInputType
                          .emailAddress,
      
                      isPassword: false,
                      isObscureText: false,
                    ),
      
                    SizedBox(height: 18.h),
      
                    /// Password
                    CustomTextFormField(
                      controller:
                      viewModel.passwordController,
      
                      hintText:
                      "كلمة المرور",
      
                      prefixIcon: const Icon(
                        Icons
                            .lock_outline_rounded,
                        color:
                        Color(0xff64E0C0),
                      ),
      
                      validator: AppValidators
                          .validatePassword,
      
                      keyboardType:
                      TextInputType
                          .visiblePassword,
      
                      isPassword: true,
                      isObscureText: true,
                    ),
      
                    SizedBox(height: 18.h),
      
                    /// Confirm Password
                    CustomTextFormField(
                      controller:
                      viewModel.confirmPasswordController,
      
                      hintText:
                      "تأكيد كلمة المرور",
      
                      prefixIcon: const Icon(
                        Icons
                            .lock_outline_rounded,
                        color:
                        Color(0xff64E0C0),
                      ),
      
                      keyboardType:
                      TextInputType
                          .visiblePassword,
      
                      validator: (value) {
                        return AppValidators
                            .validateConfirmPassword(
                          value,
                          viewModel.passwordController
                              .text,
                        );
                      },
      
                      isPassword: true,
                      isObscureText: true,
                    ),
      
                    SizedBox(height: 28.h),
      
                    /// Register Button
                    CustomElevatedButton(
                      text: "إنشاء حساب",
      
                      onPressed: viewModel.register,
                    ),
      
                    SizedBox(height: 28.h),
      
                    /// Divider
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color:
                            Colors.grey
                                .shade800,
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
                              Colors.grey
                                  .shade500,
                            ),
                          ),
                        ),
      
                        Expanded(
                          child: Divider(
                            color:
                            Colors.grey
                                .shade800,
                          ),
                        ),
                      ],
                    ),
      
                    SizedBox(height: 28.h),
      
                    /// Login Link
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .center,
      
                      children: [
                        Text(
                          "لديك حساب بالفعل؟",
      
                          style: TextStyle(
                            color:
                            Colors.grey
                                .shade400,
                          ),
                        ),
      
                        TextButton(
                          onPressed: () {
                            Navigator
                                .pushReplacementNamed(
                              context,
                              AppRoutes
                                  .loginRoute,
                            );
                          },
      
                          child: const Text(
                            "تسجيل الدخول",
      
                            style: TextStyle(
                              color: Color(
                                  0xff64E0C0),
      
                              fontWeight:
                              FontWeight
                                  .bold,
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
  void navigateToLogin() {
    Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);
  }


}