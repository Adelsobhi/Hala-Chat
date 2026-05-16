import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_routes.dart';
import '../../view_model/explore_screen/explore_view_model .dart';
import '../home/RoomDetailsScreen/room_details_screen.dart';


class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late ExploreViewModel vm;

  @override
  @override
  void initState() {
    super.initState();

    vm = ExploreViewModel();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      vm.startListening();
    });
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => vm,
      child: Consumer<ExploreViewModel>(
        builder: (context, vm, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Container(
              color: const Color(0xff0F1117),
              child: Column(
                children: [

                  /// SEARCH
                  Padding(
                    padding: EdgeInsets.all(16.w),
                    child: TextField(
                      onChanged: vm.search,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "ابحث عن روم...",
                        hintStyle: const TextStyle(color: Colors.white54),
                        prefixIcon: const Icon(Icons.search,
                            color: Colors.white54),
                        filled: true,
                        fillColor: const Color(0xff1B1E27),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14.r),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  /// BODY
                  if (vm.isLoading)
                    const Expanded(
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (vm.filteredRooms.isEmpty)
                    const Expanded(
                      child: Center(
                        child: Text(
                          "مفيش غرف دلوقتي 😅",
                          style: TextStyle(color: Colors.white54),
                        ),
                      ),
                    )
                  else
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.all(16.w),
                        itemCount: vm.filteredRooms.length,
                        itemBuilder: (context, index) {
                          final room = vm.filteredRooms[index];

                          return Container(
                            margin: EdgeInsets.only(bottom: 12.h),
                            padding: EdgeInsets.all(14.w),
                            decoration: BoxDecoration(
                              color: const Color(0xff1B1E27),
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.chat_bubble,
                                    color: Color(0xff64E0C0)),
                                SizedBox(width: 12.w),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        room.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        room.description,
                                        style: const TextStyle(
                                            color: Colors.white54),
                                      ),
                                    ],
                                  ),
                                ),

                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => RoomDetailsScreen(
                                          room: room,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xff64E0C0),
                                          Color(0xff3BB79F),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text("دخول",
                                        style:
                                        TextStyle(color: Colors.black)),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}