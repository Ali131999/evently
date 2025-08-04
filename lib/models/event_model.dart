import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:enently/models/category_model.dart';

class EventModel {
  String id;
  CategoryModel category;
  String title;
  String description;
  DateTime dateTime;

  EventModel({
    this.id = "",
    required this.category,
    required this.title,
    required this.description,
    required this.dateTime,
  });

  EventModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'],
        category: CategoryModel.categories.firstWhere(
          //انا هنا بقوله دورلي علي اول كاتيجور بيماتش الاي دي بتاع الجيسون كاتيجوري
          (category) => category.id == json['categoryId'],
        ),
        title: json["title"],
        description: json["description"],
        dateTime: (json['timestamp'] as Timestamp).toDate(),
        //timeStampدياللي اللغه اللي
        // بتكريت فيها الديت في الجيسون بمعني اصح بيفهمها لانه مش بيفهم غير
        // الداتا تايب البيبيلت ان زي الاسترينج والنتيجر والدبل والبولين
        // لكن اي داتا تايب صناعيه مش بيفهما لازم تفهمهاله ففي
        // الحاله دي هنا انت بتبعت تاريخ ووقت فاللي بيفهم ده هو التايم استامب
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "categoryId": category.id,
    'timestamp': Timestamp.fromDate(dateTime),
  };
}
