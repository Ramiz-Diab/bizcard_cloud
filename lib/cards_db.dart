// المكان الوحيد اللي بيعرف وين البطاقات موجودة بـ Firestore.
import 'package:cloud_firestore/cloud_firestore.dart';

class CardsDb {
  // قاعدة البيانات تبعنا. (الفحوصات التلقائية بتحط هون قاعدة وهمية.)
  static FirebaseFirestore db = FirebaseFirestore.instance;

  // مجموعة cards. كل الشاشات بتاخدها من هون.
  static CollectionReference<Map<String, dynamic>> get cards =>
      db.collection('cards');
}
