abstract class RegisterInterface {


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
  void navigateToLogin();
}