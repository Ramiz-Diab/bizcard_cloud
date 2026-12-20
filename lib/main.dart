// تطبيق بطاقات الأعمال: البطاقات بتنحفظ بالسحابة، بـ Firestore.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'form_screen.dart';

Future<void> main() async {
  // 1. لازم Flutter يكون جاهز قبل ما نحكي مع Firebase.
  WidgetsFlutterBinding.ensureInitialized();
  // 2. منوصل التطبيق بمشروع Firebase تبعنا.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const BizCardApp());
}

class BizCardApp extends StatelessWidget {
  const BizCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'כרטיס ביקור',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple),
      // كل الشاشات والنوافذ من اليمين لليسار.
      builder: (context, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const FormScreen(),
    );
  }
}
