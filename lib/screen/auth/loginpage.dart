import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:parkingmudde/screen/auth/otppage.dart';
import 'package:parkingmudde/screen/auth/signinpage.dart';
import 'package:parkingmudde/screen/pageterm/termpage.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white10, toolbarHeight: 0),
      body: Form(
        // key: loginController.loginFormmain,
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 150),
                // const Spacer(),
                Image.asset(
                  'assets/logo.png', // Replace with your logo asset path
                  height: 100,
                ),
                SizedBox(height: 10),
                // Obx(
                //   () =>
                Text(
                  "Login with mobile number".tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 15),

                TextFormField(
                  textCapitalization: TextCapitalization.sentences,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    isDense: true,
                    filled: true,
                    fillColor: Colors.white,

                    labelText: "Enter Your Mobile Number",
                    labelStyle: TextStyle(color: Colors.grey, fontSize: 14),
                    floatingLabelStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Color(0XFFff6f61).withOpacity(0.5),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Color(0XFFff6f61).withOpacity(0.5),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Color(0XFFff6f61).withOpacity(0.5),
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.red),
                    ),
                  ),
                ),

                SizedBox(height: 40),

                InkWell(
                  onTap: () {
                    Get.to(
                      transition: Transition.rightToLeft, // Slide from right
                      duration: Duration(milliseconds: 300), // Slow transition
                      curve: Curves.easeOutCubic, // Smooth effect
                      Otppage(),
                    );
                  },
                  child: Container(
                    height: 45,
                    width: 250,
                    decoration: BoxDecoration(
                      color: Color(0XFF184b8c),
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
                    ),
                    child: Center(
                      child: Text(
                        "Log In",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don’t have an account ?".tr,
                      style: TextStyle(fontSize: 14),
                    ),
                    GestureDetector(
                      child: Text(
                        " Sign Up".tr,
                        style: TextStyle(
                          color: Color(0XFFfdd708),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () {
                        Get.to(
                          transition:
                              Transition.rightToLeft, // Slide from right
                          duration: Duration(
                            milliseconds: 300,
                          ), // Slow transition
                          curve: Curves.easeOutCubic, // Smooth effect
                          SignUpScreen(),
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(height: 25),

                SizedBox(height: 105),
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'By continuing, you agree to Parking Mudde '.tr,
                      style: TextStyle(fontSize: 12),
                      children: <TextSpan>[
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Pageterm(
                                  tittle: 'Terms & Conditions',
                                ),
                              ),
                            ),
                          text: 'Terms & Conditions'.tr,
                          style: TextStyle(fontSize: 11),
                        ),
                        TextSpan(
                          text: ' and '.tr,
                          style: TextStyle(fontSize: 11),
                        ),
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const Pageterm(tittle: 'Privacy Policy'),
                              ),
                            ),
                          text: 'Privacy Policy'.tr,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
