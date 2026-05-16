import '../../model/room.dart';

abstract  class AddRoomInterface {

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
  void navigateToHome();
}
