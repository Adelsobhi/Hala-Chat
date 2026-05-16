import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/core/utils/app_colors.dart';
import 'package:hala_chat/core/utils/app_styles.dart';
import 'package:hala_chat/core/utils/dialog_utils.dart';
import 'package:hala_chat/model/room.dart';
import 'package:hala_chat/providers/user_provider.dart';
import 'package:hala_chat/view_model/chat_screen/chat_screen_interface.dart';
import 'package:hala_chat/view_model/chat_screen/chat_screen_view_model.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  final Room room;

  const ChatScreen({
    super.key,
    required this.room,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    implements ChatScreenInterface {
  final ChatScreenViewModel viewModel = ChatScreenViewModel();
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    viewModel.chatScreenInterface = this;
    viewModel.room = widget.room;

    scrollController.addListener(_scrollListener);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<UserProvider>(context, listen: false);
      viewModel.currentUser = provider.user!;

      await viewModel.fetchMessages();
    });
  }

  void _scrollListener() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent * 0.85) {
      viewModel.fetchMoreMessages();
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
    super.dispose();
  }

  String formatTime(int ms) {
    final time = DateTime.fromMillisecondsSinceEpoch(ms);
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final h12 = hour % 12 == 0 ? 12 : hour % 12;
    final ampm = hour >= 12 ? "PM" : "AM";
    return "$h12:$minute $ampm";
  }

  void scrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<ChatScreenViewModel>(
        builder: (context, vm, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              backgroundColor: const Color(0xff0F1117),

              /// ================= APP BAR =================
              appBar: AppBar(
                elevation: 0,
                backgroundColor: AppColors.primaryColor,
                titleSpacing: 0,
                title: Row(
                  children: [
                    Container(
                      width: 45.w,
                      height: 45.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Colors.white,
                            Colors.white.withOpacity(0.8)
                          ],
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8.r),
                        child: Image.asset(
                          getRoomImage(widget.room.categoryId ?? ""),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.room.title ?? "",
                          style: TextStyle(
                            fontSize: 17.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          "متصل الآن",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// ================= BODY =================
              body: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/chat_bg.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  children: [
                    /// ================= MESSAGES =================
                    Expanded(
                      child: vm.messages.isEmpty && !vm.isLoadingMore
                          ? Center(
                        child: Text(
                          "ابدأ المحادثة الآن 👋",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 18.sp,
                          ),
                        ),
                      )
                          : ListView.builder(
                        controller: scrollController,
                        reverse: true,
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        itemCount: vm.messages.length +
                            (vm.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == vm.messages.length) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              ),
                            );
                          }

                          final message = vm.messages[index];
                          final isMe =
                              message.senderId == vm.currentUser.id;

                          return Align(
                            alignment: isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 4.h,
                              ),
                              child: Column(
                                crossAxisAlignment: isMe
                                    ? CrossAxisAlignment.end
                                    : CrossAxisAlignment.start,
                                children: [
                                  /// ================= SENDER NAME =================
                                  if (!isMe)
                                    Container(
                                      margin:
                                      EdgeInsets.only(bottom: 4.h),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 2.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black26,
                                        borderRadius:
                                        BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        (message.senderName ?? "")
                                            .isNotEmpty
                                            ? message.senderName!
                                            : "Unknown",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),

                                  /// ================= MESSAGE =================
                                  Container(
                                    constraints: BoxConstraints(
                                      maxWidth: 0.75.sw,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 14.w,
                                      vertical: 10.h,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: isMe
                                          ? LinearGradient(
                                        colors: [
                                          AppColors.primaryColor,
                                          const Color(0xff3BB79F)
                                        ],
                                      )
                                          : null,
                                      color:
                                      isMe ? null : Colors.white,
                                      borderRadius: BorderRadius.only(
                                        topLeft:
                                        const Radius.circular(18),
                                        topRight:
                                        const Radius.circular(18),
                                        bottomLeft: Radius.circular(
                                            isMe ? 18 : 0),
                                        bottomRight: Radius.circular(
                                            isMe ? 0 : 18),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          message.content,
                                          style: TextStyle(
                                            fontSize: 15.sp,
                                            color: isMe
                                                ? Colors.white
                                                : Colors.black87,
                                          ),
                                        ),
                                        SizedBox(height: 6.h),
                                        Align(
                                          alignment:
                                          Alignment.bottomLeft,
                                          child: Text(
                                            formatTime(
                                                message.dateTime),
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              color: isMe
                                                  ? Colors.white70
                                                  : Colors.grey.shade600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    /// ================= INPUT =================
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 8.w, vertical: 8.h),
                      color: Colors.white,
                      child: SafeArea(
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding:
                                EdgeInsets.symmetric(horizontal: 14.w),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: TextField(
                                  controller: vm.controller,
                                  textInputAction: TextInputAction.send,
                                  onSubmitted: (_) async {
                                    await vm.sendMessage();
                                    scrollToBottom();
                                  },
                                  decoration: const InputDecoration(
                                    hintText: "اكتب رسالة...",
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primaryColor,
                                    Color(0xff3BB79F)
                                  ],
                                ),
                              ),
                              child: IconButton(
                                onPressed: () async {
                                  await vm.sendMessage();
                                  scrollToBottom();
                                },
                                icon: const Icon(Icons.send,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String getRoomImage(String title) {
    switch (title.toLowerCase()) {
      case 'music':
        return 'assets/images/music.png';
      case 'movies':
        return 'assets/images/movies.png';
      case 'sports':
        return 'assets/images/sport.png';
      default:
        return 'assets/images/icon_app.png';
    }
  }

  @override
  void showMessage(String message) {
    DialogUtils.showMessage(
      context: context,
      message: message,
    );
  }
}