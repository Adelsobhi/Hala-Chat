import 'package:flutter/material.dart';
import '../../model/room.dart';
import '../../database/databaseUtils.dart';

class ExploreViewModel extends ChangeNotifier {
  List<Room> rooms = [];
  List<Room> filteredRooms = [];

  bool isLoading = true;

  void startListening() {
    Databaseutils.getRoomsStream().listen((data) {
      rooms = data;
      filteredRooms = data;

      isLoading = false;
      notifyListeners();
    }, onError: (error) {
      print("ERROR: $error");
      isLoading = false;
      notifyListeners();
    });
  }

  void search(String query) {
    if (query.isEmpty) {
      filteredRooms = rooms;
    } else {
      filteredRooms = rooms
          .where((r) =>
          r.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    notifyListeners();
  }
}