import 'package:material_ui/material_ui.dart';
import 'package:online_exam/features/auth/presentation/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: Colors.white,
      home: Login(),
      theme: ThemeData(useMaterial3: true),
    );
  }
}
