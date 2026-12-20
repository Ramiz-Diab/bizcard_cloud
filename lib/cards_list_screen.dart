// "بطاقاتي": قائمة حيّة بكل البطاقات اللي بـ Firestore.
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'biz_card.dart';
import 'card_screen.dart';
import 'cards_db.dart';

class CardsListScreen extends StatefulWidget {
  const CardsListScreen({super.key});

  @override
  State<CardsListScreen> createState() => _CardsListScreenState();
}

class _CardsListScreenState extends State<CardsListScreen> {
  // ===== حذف: منسأل أول، وبعدها منحذف =====
  Future<void> _askDelete(BizCard card) async {
    // showDialog بتستنى لحد ما النافذة تتسكّر، وبترجّع
    // القيمة اللي بعتها الزر مع Navigator.pop: يا true يا false.
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('מחיקת כרטיס'),
        content: Text('למחוק את הכרטיס של ${card.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('ביטול'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('מחק'),
          ),
        ],
      ),
    );
    if (yes != true) return;
    try {
      // TODO 12: احذف مستند هذه البطاقة من CardsDb.cards،
      //          استنى Firestore، وبعدها: if (!mounted) return;
      //          وبعدها الرسالة 'נמחק'
      await CardsDb.cards.doc(card.id).delete();
      if (!mounted) return;
      _showMessage('נמחק');
    } on FirebaseException catch (e) {
      if (!mounted) return;
      _showMessage('Firestore: ${e.code}');
    }
  }

  // رسالة قصيرة تحت. الرسالة القديمة بتنشال أول.
  void _showMessage(String text) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('הכרטיסים שלי')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('כרטיס חדש'),
                // النموذج موجود تحت هذه الشاشة، وهو أصلاً فاضي.
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
          Expanded(
            // ===== قراءة: بث حيّ من Firestore =====
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              // TODO 4: البطاقات، الأحدث أول، كبث حيّ (stream)
              stream: CardsDb.cards
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Firestore: ${snapshot.error}'));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                // TODO 5: حوّل كل مستند بـ snapshot.data!.docs
                //         لـ BizCard
                final cards = snapshot.data!.docs
                    .map((doc) => BizCard.fromDoc(doc))
                    .toList();
                // TODO 6: كم بطاقة في؟ مثلاً: '3 כרטיסים בענן'
                final countText = '${cards.length} כרטיסים בענן';
                return Column(
                  children: [
                    Text(countText),
                    Expanded(
                      child: ListView(
                        children: [
                          for (final card in cards)
                            ListTile(
                              leading: const Icon(Icons.badge_outlined),
                              title: Text(card.name),
                              subtitle: Text(card.job),
                              onTap: () {
                                // TODO 7: افتح CardScreen مع هذه البطاقة
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CardScreen(card: card),
                                  ),
                                );
                              },
                              onLongPress: () {
                                // TODO 11: اسأل إذا بدنا نحذف هذه البطاقة
                                _askDelete(card);
                              },
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
