import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:enently/models/event_model.dart';

class FirebaseService {
  static CollectionReference<EventModel> getEventCollection() =>
      FirebaseFirestore.instance
          .collection("events")
          .withConverter(
            fromFirestore: (docSnapshot, _) =>
                EventModel.fromJson(docSnapshot.data()!),
            toFirestore: (event, _) => event.toJson(),
          );

  static Future<void> createEvent(EventModel event) {
    CollectionReference<EventModel> eventsCollection = getEventCollection();
    DocumentReference<EventModel> doc = eventsCollection.doc();
    event.id = doc.id;

    ///انا هنا بقوله خلي الاي دي الجنيريت يتساوي بالايدي بتاعي بدل ما اكتبه بايدي
    return doc.set(event);
  }
}
