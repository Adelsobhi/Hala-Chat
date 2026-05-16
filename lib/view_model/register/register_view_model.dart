import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hala_chat/view_model/register/register_interface.dart';

import '../../database/databaseUtils.dart';
import '../../model/my_user.dart';

class RegisterViewModel extends ChangeNotifier{
  final formKey = GlobalKey<FormState>();
 late RegisterInterface registerInterface;
  final TextEditingController fullNameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPasswordController = TextEditingController();
  void register() async{
    //todo: register
    if (formKey.currentState!.validate()) {

      try {
        registerInterface.showLoading();
        final result = await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: emailController.text.trim(), password: passwordController.text.trim());
        MyUser user = MyUser(id:result.user!.uid ,
            fullName: fullNameController.text.trim(),
            email: emailController.text.trim());
        await Databaseutils.addUserToFireStore(user);

        registerInterface.hideLoading();
        registerInterface.showMessage(message:'تم تسجيل البيانات', title: 'عملية ناجحة ');
        Future.delayed(const Duration(milliseconds: 800), () {
          registerInterface.navigateToLogin();
        });


      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          registerInterface.hideLoading();
          registerInterface.showMessage(message:"كلمة المرور المقدمة ضعيفة جداً.", title: ' خطا ');
          print('كلمة المرور المقدمة ضعيفة جداً.');
          // يمكنك هنا إظهار SnackBar أو Alert للمستخدم
        } else if (e.code == 'email-already-in-use') {
          registerInterface.hideLoading();
          registerInterface.showMessage(message:"هذا البريد الإلكتروني مسجل بالفعل لمستخدم آخر.", title: ' خطا ');
          print('هذا البريد الإلكتروني مسجل بالفعل لمستخدم آخر.');
        }   else {
          print('حدث خطأ غير متوقع: ${e.message}');
          registerInterface.hideLoading();
          registerInterface.showMessage(message:e.message.toString(), title: ' خطا ');

        }
      } catch (e) {
        print('حدث خطأ ما: $e');
        registerInterface.hideLoading();
        registerInterface.showMessage(message:e.toString(), title: ' خطا ');

      }
    }
  }
}