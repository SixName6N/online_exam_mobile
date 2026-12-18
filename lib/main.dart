import 'package:material_ui/material_ui.dart';
import 'package:online_exam/features/auth/presentation/login_page.dart';
import 'package:online_exam/features/student/presentation/student_home_page.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:online_exam/features/splash/splash_page.dart';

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
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: GoogleFonts.inter().fontFamily,
        fontFamilyFallback: [
          GoogleFonts.notoSansThai().fontFamily!,
        ],
      ),
    );
  }
}
