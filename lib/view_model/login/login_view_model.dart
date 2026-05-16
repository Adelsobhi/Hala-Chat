import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hala_chat/view_model/register/register_interface.dart';

import '../../database/databaseUtils.dart';
import 'login_interface.dart';

class LoginViewModel extends ChangeNotifier{
  final formKey = GlobalKey<FormState>();
 late LoginInterface loginInterface;

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  void login() async{
    //todo: login
    if (formKey.currentState!.validate()) {

      try {
        loginInterface.showLoading();

        var result=await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        loginInterface.hideLoading();

        loginInterface.showMessage(
          message: 'تسجيل دخول ناجح',
          title: 'عملية ناجحة',
        );
        //
         var userObj= await Databaseutils.readUserFromFireStore(result.user!.uid);




        Future.delayed(const Duration(milliseconds: 800), () {
          loginInterface.navigateToHome(userObj!);
        });



      } on FirebaseAuthException catch (e) {
        loginInterface.hideLoading();

        if (e.code == 'user-not-found') {
          loginInterface.showMessage(
            message: 'لا يوجد مستخدم بهذا البريد الإلكتروني.',
            title: 'خطأ',
          );
        } else if (e.code == 'wrong-password') {
          loginInterface.showMessage(
            message: 'كلمة المرور غير صحيحة.',
            title: 'خطأ',
          );
        } else {
          loginInterface.showMessage(
            message: 'حدث خطأ في تسجيل الدخول',
            title: 'خطأ',
          );
        }

      } catch (e) {
        loginInterface.hideLoading();

        loginInterface.showMessage(
          message: 'تأكد من اتصالك بالإنترنت وحاول مرة أخرى',
          title: 'خطأ في الشبكة',
        );
      }
    }
  }
}