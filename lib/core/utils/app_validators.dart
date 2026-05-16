class AppValidators {
  AppValidators._();

  static String? validateEmail(String? val) {
    RegExp emailRegex = RegExp(
        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    if (val == null || val.trim().isEmpty) {
      return 'يرجى إدخال البريد الإلكتروني';
    } else if (emailRegex.hasMatch(val) == false) {
      return 'البريد الإلكتروني غير صالح';
    }
    return null;
  }

  static String? validatePassword(String? val) {
    RegExp passwordRegex = RegExp(r'^(?=.*[a-zA-Z])(?=.*[0-9])');
    if (val == null || val.isEmpty) {
      return 'يرجى إدخال كلمة المرور';
    } else if (val.length < 8 || !passwordRegex.hasMatch(val)) {
      return 'يجب أن تحتوي على 8 أحرف وأرقام على الأقل';
    }
    return null;
  }

  static String? validateConfirmPassword(String? val, String? password) {
    if (val == null || val.isEmpty) {
      return 'يرجى تأكيد كلمة المرور';
    } else if (val != password) {
      return 'كلمة المرور غير متطابقة';
    }
    return null;
  }

  static String? validateFullName(String? val) {
    if (val == null || val.isEmpty) {
      return 'يرجى إدخال الاسم بالكامل';
    }
    return null;
  }
}