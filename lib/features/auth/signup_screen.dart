import 'package:flutter/material.dart';
import 'package:flutter_application_mal3aby_new/features/auth/home/home_screen.dart';
import 'auth_service.dart';
import '../../core/colors.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool isLoading = false;

  Future<void> signUpUser() async {
    debugPrint("SIGN UP BUTTON CLICKED");

    if (!_formKey.currentState!.validate()) {
      debugPrint("FORM VALIDATION FAILED");
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("كلمة المرور وتأكيدها غير متطابقين")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      debugPrint("START FIREBASE SIGN UP");

      final user = await AuthService().signUp(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      debugPrint("FIREBASE RESPONSE: $user");

      if (user != null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    } catch (e) {
      debugPrint("SIGN UP ERROR: $e");

      String errorMsg = "حدث خطأ أثناء إنشاء الحساب";

      final error = e.toString();
      if (error.contains("email-already-in-use")) {
        errorMsg = "الإيميل مستخدم مسبقًا";
      } else if (error.contains("invalid-email")) {
        errorMsg = "الإيميل غير صحيح";
      } else if (error.contains("weak-password")) {
        errorMsg = "كلمة المرور ضعيفة جدًا";
      } else if (error.contains("CONFIGURATION_NOT_FOUND")) {
        errorMsg = "Firebase غير مُعد بشكل صحيح (راجع الإعدادات)";
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMsg)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),

                Text(
                  "إنشاء حساب جديد 🏟️",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dark,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "ابدأ اللعب واحجز ملاعبك بسهولة",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 32),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: "البريد الإلكتروني",
                    prefixIcon: Icon(Icons.email),
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(14)),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "من فضلك أدخل البريد الإلكتروني";
                    }
                    if (!value.contains('@')) {
                      return "الإيميل غير صالح";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: "كلمة المرور",
                    prefixIcon: Icon(Icons.lock),
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(14)),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "من فضلك أدخل كلمة المرور";
                    }
                    if (value.length < 6) {
                      return "كلمة المرور قصيرة جدًا";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: "تأكيد كلمة المرور",
                    prefixIcon: Icon(Icons.lock_outline),
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(14)),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "من فضلك أعد إدخال كلمة المرور";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : signUpUser,
                    child: isLoading
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            "إنشاء الحساب",
                            style: TextStyle(fontSize: 16),
                          ),
                  ),
                ),

                const SizedBox(height: 16),

                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("لديك حساب؟ تسجيل الدخول"),
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
