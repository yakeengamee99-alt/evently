import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/event_category.dart';
import 'package:evently/models/events.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EventsDatabase {
  static FirebaseFirestore db = FirebaseFirestore.instance;
  static CollectionReference<Events> getCollectionReference() {
    return db
        .collection("events")
        .withConverter(
          fromFirestore: Events.fromFirestore,
          toFirestore: (Events events, options) => events.toFireStore(),
        );
  }

  static Future<void> addEvent(Events events) async {
    var ref = getCollectionReference();
    var doc = ref.doc();
    events.id = doc.id;
    await doc.set(events);
  }

  static Future<List<Events>> getEvents() async {
    var docs = await getCollectionReference().get();
    var events = docs.docs.map((docs) => docs.data()).toList();
    return events;
  }

  static Stream<QuerySnapshot<Events>> getAllEventsStream(String categoryId) {
    if (categoryId == "All") {
      return getCollectionReference()
          .where(
            "fullDateTime",
            isGreaterThan: DateTime.now().millisecondsSinceEpoch,
          )
          .snapshots();
    }
    return getCollectionReference()
        .where("category", isEqualTo: categoryId)
        .snapshots();
  }

  static Future<void> toggleEventLike(Events event) async {
    var uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    if (event.likes.contains(uid)) {
      event.likes.remove(uid);
    } else {
      event.likes.add(uid ?? "");
    }
    await getCollectionReference().doc(event.id).update(event.toFireStore());
  }

  static Stream<QuerySnapshot<Events>> getFavouriteEventStream(String query) {
    var uid = FirebaseAuth.instance.currentUser?.uid ?? "";
    return getCollectionReference()
        .where("likes", arrayContains: uid)
        .snapshots();
  }

  static Future<void> updateEvent(Events event) async {
    await getCollectionReference().doc(event.id).update(event.toFireStore());
  }

  static Future<void> deleteEvent(String eventId) async {
    await getCollectionReference().doc(eventId).delete();
  }
}
