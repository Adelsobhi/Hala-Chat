import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../model/message.dart';
import '../../model/my_user.dart';
import '../../model/room.dart';
import 'chat_screen_interface.dart';

class ChatScreenViewModel extends ChangeNotifier {
  late ChatScreenInterface chatScreenInterface;
  late MyUser currentUser;
  late Room room;

  final TextEditingController controller = TextEditingController();

  // لستة الرسائل المحملة حالياً
  List<Message> messages = [];

  bool isLoadingMore = false;
  bool hasMoreMessages = true;
  DocumentSnapshot? lastDocument;
  final int documentLimit = 20;

  /// ================= FETCH INITIAL MESSAGES =================
  // بنادي على الدالة دي أول ما ندخل الشات عشان تجيب أول 20 رسالة
  Future<void> fetchMessages() async {
    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await FirebaseFirestore.instance
          .collection('rooms')
          .doc(room.roomId)
          .collection('messages')
          .orderBy('dateTime', descending: true)
          .limit(documentLimit)
          .get();

      if (snapshot.docs.isNotEmpty) {
        lastDocument = snapshot.docs.last;
        messages = snapshot.docs.map((doc) => Message.fromJson(doc.data())).toList();
        if (snapshot.docs.length < documentLimit) {
          hasMoreMessages = false;
        }
      } else {
        hasMoreMessages = false;
      }
      notifyListeners();
    } catch (e) {
      chatScreenInterface.showMessage("خطأ في تحميل الرسائل: ${e.toString()}");
    }
  }

  /// ================= FETCH MORE MESSAGES (PAGINATION) =================
  // الدالة دي بتشتغل لما المستخدم يعمل سكرول لفوق
  Future<void> fetchMoreMessages() async {
    if (isLoadingMore || !hasMoreMessages) return;

    isLoadingMore = true;
    notifyListeners();

    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await FirebaseFirestore.instance
          .collection('rooms')
          .doc(room.roomId)
          .collection('messages')
          .orderBy('dateTime', descending: true)
          .startAfterDocument(lastDocument!)
          .limit(documentLimit)
          .get();

      if (snapshot.docs.isNotEmpty) {
        lastDocument = snapshot.docs.last;
        final newMessages = snapshot.docs.map((doc) => Message.fromJson(doc.data())).toList();
        messages.addAll(newMessages);

        if (snapshot.docs.length < documentLimit) {
          hasMoreMessages = false;
        }
      } else {
        hasMoreMessages = false;
      }
    } catch (e) {
      chatScreenInterface.showMessage("خطأ في تحميل المزيد: ${e.toString()}");
    } finally {
      isLoadingMore = false;
      notifyListeners();
    }
  }

  /// ================= SEND MESSAGE =================
  Future<void> sendMessage() async {
    final content = controller.text.trim();
    if (content.isEmpty) return;

    Message message = Message(
      roomId: room.roomId,
      content: content,
      senderId: currentUser.id,
      senderName: currentUser.fullName,
      dateTime: DateTime.now().millisecondsSinceEpoch,
    );

    try {
      controller.clear();

      // بنضيف الرسالة محلياً في القائمة فوراً عشان تظهر للمستخدم بدون انتظار الـ Firebase
      messages.insert(0, message);
      notifyListeners();

      await FirebaseFirestore.instance
          .collection('rooms')
          .doc(room.roomId)
          .collection('messages')
          .add(message.toJson()); // تأكد أن موديل الـ Message يحتوي على toJson()

    } catch (e) {
      chatScreenInterface.showMessage(e.toString());
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}