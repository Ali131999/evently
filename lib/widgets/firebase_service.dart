import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:enently/models/event_model.dart';
import 'package:enently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  static CollectionReference<EventModel> getEventCollection() => //1
  FirebaseFirestore.instance
          .collection("events")
      .withConverter(
        //دورها توضح نوع الكوليكشن ده جيسون ولا داتا بلغه دارت <=
        fromFirestore: (docSnapshot, _) =>
            EventModel.fromJson(docSnapshot.data()!),
        //انا هنا بشرحله ازاي يحول من جيسون لداتا
        toFirestore: (event, _) => event
            .toJson(), //ازاي يحول من الداتا لجيسون التحويل ده عشان اماتش بين فاير بيز واللغه بتاعتي
      );

  static CollectionReference<UserModel> getUserCollection() => FirebaseFirestore
      .instance
      .collection("users")
      .withConverter(
        fromFirestore: (docSnapshot, _) =>
            UserModel.fromJson(docSnapshot.data()!),
        toFirestore: (user, _) => user.toJson(),
      );

  static Future<void> createEvent(EventModel event) {
    //2
    CollectionReference<EventModel> eventsCollection = getEventCollection();
    DocumentReference<EventModel> doc = eventsCollection.doc();
    event.id = doc.id;

    ///انا هنا بقوله خلي الاي دي الجنيريت يتساوي بالايدي بتاعي بدل ما اكتبه بايدي
    return doc.set(event);
  }

  static Future<void> deleteEvent(EventModel event) {
    /////
    CollectionReference<EventModel> eventsCollection = getEventCollection();
    DocumentReference<EventModel> doc = eventsCollection.doc(event.id);
    return doc.delete();
  }

  static Future<void> editEvent(EventModel event) {
    CollectionReference<EventModel> eventsCollection = getEventCollection();
    DocumentReference<EventModel> doc = eventsCollection.doc(event.id);
    return doc.set(event);
  }

  static Future<List<EventModel>> getEvents() async {
    CollectionReference<EventModel> eventsCollection = getEventCollection();
    QuerySnapshot<EventModel> querySnapshot = await eventsCollection
        .orderBy("timestamp")
        ///لترتييب
        .get();
    return querySnapshot.docs.map((docSnapshot) => docSnapshot.data()).toList();
  }

  static Future<UserModel> register({
    required String name,
    required String emile,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: emile, password: password);
    credential.user!.uid;
    UserModel user = UserModel(
      id: credential.user!.uid,
      name: name,
      emile: emile,
    );
    CollectionReference<UserModel> usersCollection = getUserCollection();
    await usersCollection.doc(user.id).set(user);
    return user;
  }

  static Future<UserModel> login({
    required String name,
    required String emile,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: emile, password: password);
    CollectionReference<UserModel> usersCollection = getUserCollection();
    DocumentSnapshot<UserModel> docSnapshot = await usersCollection
        .doc(credential.user!.uid)
        .get();
    return docSnapshot.data()!;
  }

  static Future<void> logout = FirebaseAuth.instance.signOut();
}
