import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:parkingmudde/screen/homepage/mainpage.dart';

import 'package:sms_autofill/sms_autofill.dart';

class Otppage extends StatefulWidget {
  const Otppage({super.key});

  @override
  State<Otppage> createState() => _OtppageState();
}

class _OtppageState extends State<Otppage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 150),
                    Center(
                      child: Image.asset(
                        'assets/logo.png', // Replace with your logo asset path
                        height: 100,
                      ),
                    ),
                    SizedBox(height: 25),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        '${'Please enter OTP sent to your mobile number '.tr}\n  8488448848',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    SizedBox(height: 50),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * .70,
                      child: PinFieldAutoFill(
                        codeLength: 4, // Match the OTP length
                        autoFocus: true,

                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.number,
                        inputFormatters: <TextInputFormatter>[
                          LengthLimitingTextInputFormatter(6),
                          FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                        ],
                        decoration: BoxLooseDecoration(
                          textStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Theme.of(context).primaryColor,
                          ),
                          gapSpace: 30, // Space between fields
                          strokeWidth: 2.0, // ✅ Increase border width here
                          radius: Radius.circular(
                            8,
                          ), // Optional: Adjust corner radius
                          strokeColorBuilder: FixedColorBuilder(
                            Color(0XFFfdd708),
                          ), // Border color
                          bgColorBuilder: FixedColorBuilder(
                            Colors.white,
                          ), // Background color
                        ),
                        onCodeChanged: (value) {
                          if (value != null && value.length == 4) {}
                        },
                        onCodeSubmitted: (code) {},
                      ),
                    ),
                    SizedBox(height: 15),

                    // Obx(
                    //   () =>
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "Didn't you get code? ",
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),

                          TextSpan(
                            recognizer: TapGestureRecognizer()..onTap = () {},
                            text: 'Resend',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 15),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: () {
                          Get.offAll(Dash());
                        },
                        child: Container(
                          width: 250,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Color(0XFF184b8c),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(20),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Verify",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // ),
                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
