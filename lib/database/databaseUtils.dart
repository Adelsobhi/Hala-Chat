import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/message.dart';
import '../model/my_user.dart';
import '../model/room.dart';

class Databaseutils {

  //دي Function بترجع Collection الخاصة   todo
  static CollectionReference<MyUser> getUsersCollection() {
    return FirebaseFirestore.instance.collection(MyUser.collectionName)
        .withConverter(
        fromFirestore: (snapshot, _) => MyUser.fromJson(snapshot.data()!),
        toFirestore: (user, _) => user.toJson());
  }

  static CollectionReference<Room> getRoomsCollection() {
    return FirebaseFirestore.instance.collection(Room.collectionName)
        .withConverter(
        fromFirestore: (snapshot, _) => Room.fromJson(snapshot.data()!),
        toFirestore: (room, _) => room.toJson());
  }



  static CollectionReference<Message> getMessageCollection(String roomId) {
    return getRoomsCollection()
        .doc(roomId)
        .collection(Message.collectionName)
        .withConverter<Message>(
      fromFirestore: (snapshot, _) =>
          Message.fromJson(snapshot.data()!),

      toFirestore: (message, _) => message.toJson(),
    );
  }
  //////////////////////////////// //////////////////
  //todo   دي مسؤولة عن إضافة يوزر.
  static Future<void> addUserToFireStore(MyUser user) {
    return getUsersCollection().doc(user.id).set(user);
  }
  static Future<void> addRoomToFireStore(Room room)async {
    var docRef= await getRoomsCollection().doc();
    room.roomId=docRef.id;
    return docRef.set(room);


  }
  static Future<void> addMessageToFireStore(Message message) async {

    var collection =
    getMessageCollection(message.roomId);

    var docRef = collection.doc();

    message.id = docRef.id;

    await docRef.set(message);
  }
//////////////////////////////////////////////////
  //todo:    Firestore دي تجيب يوزر من .
  static Future<MyUser?> readUserFromFireStore(String id) async {
    var querySnapShot = await getUsersCollection().doc(id).get();
    return querySnapShot.data();
  }
  static Stream<QuerySnapshot<Room>> readRoomFromFireStore() {
    return getRoomsCollection().snapshots();
  }
  static Stream<List<Room>> getRoomsStream() {
    return FirebaseFirestore.instance
        .collection("room")
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Room.fromJson(doc.data());;
      }).toList();
    });
  }
  static Stream<QuerySnapshot<Message>> readMessageFromFireStore(String roomId) {
    return getMessageCollection(roomId)
        .orderBy('dateTime',descending: true)
        .snapshots();
  }


}


