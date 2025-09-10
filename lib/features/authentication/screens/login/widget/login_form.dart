import 'package:flutter/material.dart';
import 'package:get/get.dart' show Get, GetNavigation, Inst;
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:ticket_gateway/features/authentication/controllers/login_controller.dart';
import 'package:ticket_gateway/features/authentication/screens/password_configuration/forget_password.dart';
import 'package:ticket_gateway/features/authentication/screens/signup/signup.dart';
import 'package:ticket_gateway/navigation_menu.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/http/login_api.dart';

class TLoginForm extends StatelessWidget {
  const TLoginForm({super.key});

  @override
  Widget build(BuildContext context) {

     final controller = Get.put(LoginController());
    return Form(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: TSize.spaceBtwSections),
        child: Column(
          children: [
            //email
            TextFormField(
              controller: controller.emailController,
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: "email ",
              ),
            ),
            SizedBox(height: TSize.spaceBtwInputFields),

            //Password
            TextFormField(
              controller: controller.passwordController,
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                labelText: "Password ",
                suffixIcon: Icon(Iconsax.eye_slash),
              ),
            ),
            SizedBox(height: TSize.spaceBtwInputFields / 2),

            /// Remember Me and foret Password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ///Remember Me
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    const Text("Remember me"),
                  ],
                ),

                ///Forget Password
                TextButton(
                  onPressed: (){
                    Get.to(() => ForgetPassword());
                    
                    },
                  child: Text("Forget Password"),
                ),
              ],
            ),

            const SizedBox(height: TSize.spaceBtwSections),

            /// sign In button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){
                  LoginApi.login(controller.emailController.text, controller.passwordController.text);
                  // Get.to(() => NavigationMenu());

                },
                child: const Text("Sign in"),
              ),
            ),
            const SizedBox(height: TSize.spaceBtwItems),

            /// Create Account Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Get.to(() => SignupScreen()),
                child: Text("Create Account"),
              ),
            ),

            const SizedBox(height: TSize.spaceBtwSections),
          ],
        ),
      ),
    );
  }
}
