import 'package:flutter/material.dart';
import 'package:hala_chat/database/databaseUtils.dart';
import '../../model/category.dart';
import '../../model/room.dart';
import 'add_room_interface.dart';

class AddRoomViewModel extends ChangeNotifier {
  late AddRoomInterface addRoomInterface;
  final formKey = GlobalKey<FormState>();
  TextEditingController roomNameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  Category? selectedItem; // تأكد من استخدام النوع الصحيح للكلاس لديك

  void addRoom() async {
    // 1. التحقق من صحة الحقول (Validation)
    if (formKey.currentState!.validate()) {

      // التأكد من اختيار فئة الغرفة
      if (selectedItem == null) {
        addRoomInterface.showMessage(message: 'يرجى اختيار نوع الغرفة');
        return;
      }

      try {
        // 2. إظهار واجهة التحميل
        addRoomInterface.showLoading();

        // 3. تجهيز بيانات الغرفة
        Room room = Room(
          roomId: '',
          title: roomNameController.text,
          description: descriptionController.text,
          categoryId: selectedItem!.id,
        );

        // 4. محاولة الحفظ في Firebase
        await Databaseutils.addRoomToFireStore(room);

        // 5. في حالة النجاح
        addRoomInterface.hideLoading();
        addRoomInterface.showMessage(message: 'تم إنشاء الغرفة بنجاح');

        // الانتقال لصفحة أخرى أو تفريغ الحقول (اختياري)
        addRoomInterface.navigateToHome();
        clearData();

      } catch (e) {
        // 6. في حالة حدوث خطأ
        addRoomInterface.hideLoading();
        addRoomInterface.showMessage(message: 'حدث خطأ: ${e.toString()}');
      }
    }
  }

  // دالة لتنظيف الحقول بعد النجاح
  void clearData() {
    roomNameController.clear();
    descriptionController.clear();
    selectedItem = null;
    notifyListeners();
  }}

