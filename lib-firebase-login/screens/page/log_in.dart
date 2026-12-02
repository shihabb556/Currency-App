import 'package:firebase_auth_app/Controller/auth_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

class LogIn extends StatelessWidget {
  const LogIn({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());
    return Obx(() {
      return Scaffold(
        backgroundColor: const Color(0xfff5f7fb),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  const Icon(Icons.lock_outline, size: 55, color: Colors.blue),

                  const SizedBox(height: 20),

                  const Text(
                    'Welcome Back !',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    controller.isLogIn.value
                        ? 'Sign In to Continue'
                        : 'Create An account to continue',
                    textAlign: .center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 30),
                  Form(
                    key: controller.key,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: .next,
                          decoration: InputDecoration(
                            labelText: "Email Addresh",
                            prefixIcon: Icon(Icons.email_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: ((value) {
                            if (value == null && value!.isEmpty) {
                              return "Pleace Enter A Email";
                            }
                            if (!value.contains('@gmail.com')) {
                              return "Please Enter Valid Mail";
                            }
                            return null;
                          }),
                        ),
                        SizedBox(height: 18),
                        TextFormField(
                          controller: controller.passwordController,
                          obscureText: !controller.isPasswordVisible.value,
                          textInputAction: controller.isLogIn.value
                              ? TextInputAction.done
                              : TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () {
                                controller.showConfirmPass();
                              },
                              icon: Icon(
                                controller.isPasswordVisible.value
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: ((value) {
                            if (value == null && value!.isEmpty) {
                              return "Please Enter a Password";
                            }
                            if (value.length < 6) {
                              return "Must Be 6 Digit";
                            }
                            return null;
                          }),
                        ),
                        if (controller.isLogIn.value) ...[
                          SizedBox(height: 10),
                          Align(
                            alignment: .bottomRight,
                            child: Text("Forget Password!"),
                          ),
                        ],
                        if (!controller.isLogIn.value) ...[
                          SizedBox(height: 18),
                          TextFormField(
                            controller: controller.confrimPassController,
                            obscureText:
                                !controller.isConfirmPasswordVisible.value,
                            decoration: InputDecoration(
                              labelText: 'Confrom Password',
                              prefixIcon: Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  controller.showConfirmPass();
                                },
                                icon: Icon(
                                  controller.isConfirmPasswordVisible.value
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            validator: ((value) {
                              if (value == null && value!.isEmpty) {
                                return "Please Enter a Password";
                              }
                              if (value.length < 6) {
                                return "Must Be 6 Digit";
                              }
                              if (controller.passwordController.text.trim() !=
                                  controller.confrimPassController.text
                                      .trim()) {
                                return "Password Not Macth";
                              }
                              return null;
                            }),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: () {
                      controller.onSubmit();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    child: Text(
                      controller.isLogIn.value ? 'sign In' : "sign Up",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        controller.isLogIn.value
                            ? "Don't have an account?"
                            : "Already Have an Account?",
                      ),
                      TextButton(
                        onPressed: () {
                          controller.resetState();
                        },
                        child: Text(
                          controller.isLogIn.value ? 'Sign Up' : 'Sign In',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
