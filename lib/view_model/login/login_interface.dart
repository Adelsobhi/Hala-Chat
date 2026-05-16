import '../../model/my_user.dart';

abstract class LoginInterface {


  void showLoading();

  void hideLoading();

  void showMessage({
    required String message,
    String? title,
    String? posActionName,
    Function? posAction,
    String? negActionName,
    Function? negAction,
  });
  void navigateToHome(MyUser user);
}