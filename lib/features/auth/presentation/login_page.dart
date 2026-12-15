import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:online_exam/features/auth/presentation/widgets/role_toggle.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isTeacher = false;
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsetsGeometry.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/logo.png', width: 80, height: 80),

                Text(
                  'ExamHub',
                  style: TextStyle(
                    color: Color(0xFF015B7E),
                    fontSize: 24,
                    fontWeight: FontWeight(700),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'ระบบคลังข้อสอบและตรวจข้อสอบออนไลน์',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight(400)),
                ),

                const SizedBox(height: 20),

                RoleToggle(
                  isTeacher: isTeacher,
                  onChanged: (val) => setState(() => isTeacher = val),
                ),

                const SizedBox(height:40),

                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.3),
                    ),

                    borderRadius: BorderRadius.circular(8),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'รหัสบุคลากร หรือ อีเมลโรงเรียน',
                      style: TextStyle(fontWeight:FontWeight(500)),
                      ),

                      const SizedBox(height: 5),

                      TextFormField(
                        decoration: InputDecoration(
                          hintText: 'กรอกรหัสบุคลากร หรือ อีเมลโรงเรียน',
                          hintStyle: TextStyle(
                            fontSize: 13,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 15,
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.grey.withValues(alpha: 0.3),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text('รหัสผ่าน', style: TextStyle(fontWeight: FontWeight(500)),),

                      const SizedBox(height: 5),

                      TextFormField(
                        obscureText: true,
                        decoration: InputDecoration(
                          // isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 15,
                          ),
                          hintText: 'กรอกรหัสผ่าน',
                          hintStyle: TextStyle(
                            fontSize: 13,
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.grey.withValues(alpha: 0.3),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: rememberMe,
                              onChanged: (val) =>
                                  setState(() => rememberMe = val ?? false),
                              activeColor: const Color(
                                0xFF005B7E,
                              ), // สีตอนติ๊กถูก
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  5,
                                ), // ขอบมนเหมือนในรูป
                              ),
                              side: BorderSide(
                                color: Colors.grey.withValues(
                                  alpha: 0.5,
                                ), // สีกรอบตอนยังไม่ติ๊ก
                              ),
                            ),
                          ),

                          const SizedBox(width: 8),

                          GestureDetector(
                            onTap: () =>
                                setState(() => rememberMe = !rememberMe),
                            child: const Text('จดจำการเข้าสู่ระบบบนอุปกรณ์นี้'),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Color(0xFF015B7E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),

                          onPressed: () {},
                          child: Text('เข้าสู่ระบบ (Sign In)'),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 60,),

                SizedBox(
                  width: double.infinity,
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'หากมีปํญหาโปรดติดต่อฝ่ายธุระการ',
                        style: TextStyle(
                          fontWeight: FontWeight(500),
                          color: Color(0xFF015B7E),
                          fontSize: 12,
                          
                        ),
                      ),

                      SizedBox(height: 10,),

                      Text(
                        '©​ SixName6N',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight(300)
                          
                        ),

                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
