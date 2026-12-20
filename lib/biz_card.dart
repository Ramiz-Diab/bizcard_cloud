// بطاقة أعمال وحدة.
import 'package:cloud_firestore/cloud_firestore.dart';

class BizCard {
  // اسم المستند بـ Firestore. إذا '' يعني البطاقة لسا ما انحفظت.
  // الـ id ما بينحفظ كحقل جوّا المستند.
  final String id;
  // الحقول الأربعة اللي بتنحفظ بالمستند.
  final String name;
  final String job;
  final String phone;
  final String site;

  const BizCard({
    this.id = '',
    required this.name,
    required this.job,
    required this.phone,
    required this.site,
  });

  // بتحوّل البطاقة لحقول مستند. بدون id هون!
  Map<String, dynamic> toMap() {
    return {'name': name, 'job': job, 'phone': phone, 'site': site};
  }

  // بتحوّل مستند إجا من Firestore لبطاقة.
  factory BizCard.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return BizCard(
      id: doc.id,
      name: '${data['name'] ?? ''}',
      job: '${data['job'] ?? ''}',
      phone: '${data['phone'] ?? ''}',
      site: '${data['site'] ?? ''}',
    );
  }

  // نفس البطاقة، بس مع الـ id اللي أعطاه Firestore.
  BizCard withId(String newId) {
    return BizCard(id: newId, name: name, job: job, phone: phone, site: site);
  }
}
