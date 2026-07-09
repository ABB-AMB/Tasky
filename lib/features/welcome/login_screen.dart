import 'package:flutter/material.dart';
import 'package:tasky/features/navigation/main_screen.dart';
import 'package:tasky/core/helper/custom_svg_picture.dart';
import 'package:tasky/core/helper/custom_text_form_field.dart';
import 'package:tasky/services/preferences_manager.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomSvgPicture.withoutColor(
                      path: 'lib/assets/images/logo.svg',
                      height: 42,
                      width: 42,
                    ),
                    SizedBox(width: 16),
                    Text(
                      "Tasky",
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(fontSize: 28),
                    ),
                  ],
                ),
                SizedBox(height: 108),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 16),
                    Text(
                      "Welcome To Tasky ",
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    CustomSvgPicture.withoutColor(
                      path: 'lib/assets/images/waving_hand.svg',
                      height: 28,
                      width: 28,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  "Your productivity journey starts here.",
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.displaySmall!.copyWith(fontSize: 16),
                ),
                CustomSvgPicture.withoutColor(
                  path: "lib/assets/images/pana.svg",
                  width: 343,
                  height: 290,
                ),
                SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  child: CustomTextFormField(
                    validator: (String? value) {
                      if (value == null || value.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            elevation: 10,
                            content: Text(
                              "This field is required",
                              style: TextStyle(color: Colors.white),
                            ),
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return "Pleas Enter Your Name";
                      }
                    },
                    controller: controller,
                    hintText: "e.g. Sarah Khalid",
                    title: 'Full Name',
                  ),
                ),
                SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(fixedSize: Size(340, 40)),
                    onPressed: () async {
                      if (_key.currentState?.validate() ?? false) {
                        await PreferencesManager().setString(
                          "userName",
                          controller.value.text,
                        );
                        controller.clear();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return MainScreen();
                            },
                          ),
                        );
                      }
                    },
                    child: Text(
                      "Let’s Get Started",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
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
