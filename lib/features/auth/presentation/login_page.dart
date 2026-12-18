import 'package:material_ui/material_ui.dart';
import 'package:online_exam/features/auth/widgets/role_toggle.dart';
import 'package:online_exam/features/auth/data/auth_service.dart';
import 'package:online_exam/features/student/presentation/student_home_page.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isTeacher = false;
  bool rememberMe = false;
  bool isLoading = false;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('กรุณากรอกอีเมลและรหัสผ่าน')),
      );
      return;
    }

    setState(() => isLoading = true);
    try {
      await AuthService.login(
        email: email,
        password: password,
        isTeacher: isTeacher,
      );
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StudentHomePage()),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  InputDecoration _fieldDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Color(0xFF626B75), fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFC3C9CF)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF005B7E), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF005B7E);
    const fieldLabelStyle = TextStyle(
      color: Color(0xFF1C2328),
      fontWeight: FontWeight.w700,
      fontSize: 14,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/logo.png', width: 86, height: 86),
                  const SizedBox(height: 6),
                  const Text(
                    'ExamHub',
                    style: TextStyle(
                      color: teal,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'ระบบคลังข้อสอบและตรวจข้อสอบออนไลน์',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF30383F), fontSize: 15),
                  ),
                  const SizedBox(height: 26),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFFDDE2E6)),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x12002233),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        RoleToggle(
                          isTeacher: isTeacher,
                          onChanged: (value) =>
                              setState(() => isTeacher = value),
                        ),
                        const SizedBox(height: 22),
                        const Text(
                          'รหัสบุคลากร หรือ อีเมลโรงเรียน',
                          style: fieldLabelStyle,
                        ),
                        const SizedBox(height: 7),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _fieldDecoration('name@school.ac.th'),
                        ),
                        const SizedBox(height: 16),
                        const Text('รหัสผ่าน', style: fieldLabelStyle),
                        const SizedBox(height: 7),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          scrollPadding: const EdgeInsets.only(bottom: 60),
                          decoration: _fieldDecoration('กรอกรหัสผ่าน'),
                        ),
                        const SizedBox(height: 8),
                        CheckboxListTile(
                          value: rememberMe,
                          onChanged: (value) =>
                              setState(() => rememberMe = value ?? false),
                          activeColor: teal,
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          title: const Text(
                            'จดจำการเข้าสู่ระบบบนอุปกรณ์นี้',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: teal,
                            minimumSize: const Size(0, 50),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(11),
                            ),
                          ),
                          onPressed: isLoading ? null : _handleLogin,
                          child: isLoading
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : const Text(
                                  'เข้าสู่ระบบ (Sign In)',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'หากมีปัญหาโปรดติดต่อฝ่ายธุรการ',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: teal, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '© SixName6N',
                    style: TextStyle(color: Color(0xFF30383F), fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
