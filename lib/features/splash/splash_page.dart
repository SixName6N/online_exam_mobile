import 'package:flutter/material.dart';
import 'package:online_exam/features/auth/presentation/login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  // ตัวอย่างแสดงภาพ 1 วินาทีก่อนเข้าหน้านักเรียน
  final _ready = Future<void>.delayed(const Duration(seconds: 1));

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _ready,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return const Login();
        }

        return Scaffold(
          body: SizedBox.expand(
            child: Image.asset(
              'assets/images/splash_screen.png',
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}