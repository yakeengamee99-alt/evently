import 'package:cloud_firestore/cloud_firestore.dart';

class Events {
  String id;
  String title;
  String description;
  DateTime date;
  DateTime time;
  String ownerId;
  String category;
  List<String> likes;
  Events(
    this.id,
    this.title,
    this.description,
    this.date,
    this.time,
    this.ownerId,
    this.category, {
    List<String>? likes,
  }) : likes = likes ?? [];
  Map<String, dynamic> toFireStore() {
    final fullDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    return {
      "id": id,
      "title": title,
      "description": description,
      "date": date.millisecondsSinceEpoch,
      "time": time.millisecondsSinceEpoch,
      "fullDateTime": fullDateTime.millisecondsSinceEpoch,
      "ownerId": ownerId,
      "category": category,
      "likes": likes,
    };
  }

  factory Events.fromFirestore(
    DocumentSnapshot snapshot,
    SnapshotOptions? options,
  ) {
    final data = (snapshot.data() as Map<String, dynamic>?) ?? {};
    var likesData = data['likes'] as List<dynamic>?;
    return Events(
      data['id'] ?? snapshot.id,
      data['title'] ?? "",
      data['description'] ?? "",
      data['date'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['date'])
          : DateTime.now(),
      data['time'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['time'])
          : DateTime.now(),
      data['ownerId'] ?? "",
      data['category'] ?? "sport",
      likes: likesData?.map((e) => e.toString()).toList() ?? [],
    );
  }
}
