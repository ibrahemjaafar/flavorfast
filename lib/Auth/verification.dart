import 'package:flavorfast/ccolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Verification extends StatefulWidget {
  final String verificationId;
  final String name;
  final String phone;
  final String location;
  final String password;

  const Verification({
    super.key,
    required this.verificationId,
    required this.name,
    required this.phone,
    required this.location,
    required this.password,
  });

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  List<TextEditingController> otpControllers =
      List.generate(6, (index) => TextEditingController());
  List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  @override
  void dispose() {
    // Dispose controllers and focus nodes to prevent memory leaks
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  // Helper method to get complete OTP value
  String getOTPValue() {
    return otpControllers.map((controller) => controller.text).join();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Positioned(
              top: size.height * 0.1,
              left: size.width * 0.1,
              child: Text(
                'Verification',
                style: TextStyle(
                    color: Color(0xff181D2D),
                    fontSize: 22,
                    fontWeight: FontWeight.w500),
              )),
          Positioned(
              top: size.height * 0.15,
              left: size.width * 0.1,
              child: Text(
                'Enter the OTP code we sent you to your Number',
                style: TextStyle(
                    color: Color(0xffAAAAAA),
                    fontSize: 14,
                    fontWeight: FontWeight.w400),
              )),
          // Positioned(
          //   top: size.height * 0.2,
          //   left: size.width * 0.1,
          //   right: size.width * 0.1,
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          //     children: [
          //       // First OTP Field
          //       Container(
          //         width: 45,
          //         height: 55,
          //         decoration: BoxDecoration(
          //           color: Colors.grey.shade100,
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //         child: TextField(
          //           textAlign: TextAlign.center,
          //           style: TextStyle(
          //             fontSize: 20,
          //             fontWeight: FontWeight.bold,
          //             color: Colors.black,
          //           ),
          //           keyboardType: TextInputType.number,
          //           maxLength: 1,
          //           decoration: InputDecoration(
          //             border: InputBorder.none,
          //             counterText: '',
          //             contentPadding: EdgeInsets.zero,
          //           ),
          //           onChanged: (value) {
          //             if (value.isNotEmpty) {
          //               FocusScope.of(context).nextFocus();
          //             }
          //           },
          //         ),
          //       ),

          //       // Second OTP Field
          //       Container(
          //         width: 45,
          //         height: 55,
          //         decoration: BoxDecoration(
          //           color: Colors.grey.shade100,
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //         child: TextField(
          //           textAlign: TextAlign.center,
          //           style: TextStyle(
          //             fontSize: 20,
          //             fontWeight: FontWeight.bold,
          //             color: Colors.black,
          //           ),
          //           keyboardType: TextInputType.number,
          //           maxLength: 1,
          //           decoration: InputDecoration(
          //             border: InputBorder.none,
          //             counterText: '',
          //             contentPadding: EdgeInsets.zero,
          //           ),
          //           onChanged: (value) {
          //             if (value.isNotEmpty) {
          //               FocusScope.of(context).nextFocus();
          //             }
          //           },
          //         ),
          //       ),

          //       // Third OTP Field
          //       Container(
          //         width: 45,
          //         height: 55,
          //         decoration: BoxDecoration(
          //           color: Colors.grey.shade100,
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //         child: TextField(
          //           textAlign: TextAlign.center,
          //           style: TextStyle(
          //             fontSize: 20,
          //             fontWeight: FontWeight.bold,
          //             color: Colors.black,
          //           ),
          //           keyboardType: TextInputType.number,
          //           maxLength: 1,
          //           decoration: InputDecoration(
          //             border: InputBorder.none,
          //             counterText: '',
          //             contentPadding: EdgeInsets.zero,
          //           ),
          //           onChanged: (value) {
          //             if (value.isNotEmpty) {
          //               FocusScope.of(context).nextFocus();
          //             }
          //           },
          //         ),
          //       ),

          //       Container(
          //         width: 45,
          //         height: 55,
          //         decoration: BoxDecoration(
          //           color: Colors.grey.shade100,
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //         child: TextField(
          //           textAlign: TextAlign.center,
          //           style: TextStyle(
          //             fontSize: 20,
          //             fontWeight: FontWeight.bold,
          //             color: Colors.black,
          //           ),
          //           keyboardType: TextInputType.number,
          //           maxLength: 1,
          //           decoration: InputDecoration(
          //             border: InputBorder.none,
          //             counterText: '',
          //             contentPadding: EdgeInsets.zero,
          //           ),
          //           onChanged: (value) {
          //             if (value.isNotEmpty) {
          //               // Last field, unfocus
          //               FocusScope.of(context).unfocus();
          //             }
          //           },
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          // OTP TextFields with proper delete handling
          Positioned(
            top: size.height * 0.2,
            left: size.width * 0.1,
            right: size.width * 0.1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (index) {
                return Container(
                  width: 45,
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: RawKeyboardListener(
                    focusNode: FocusNode(),
                    onKey: (RawKeyEvent event) {
                      if (event is RawKeyDownEvent) {
                        if (event.logicalKey == LogicalKeyboardKey.backspace) {
                          if (otpControllers[index].text.isEmpty && index > 0) {
                            FocusScope.of(context)
                                .requestFocus(focusNodes[index - 1]);
                          }
                        }
                      }
                    },
                    child: TextField(
                      controller: otpControllers[index],
                      focusNode: focusNodes[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      maxLength: 1,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        counterText: '',
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: (value) {
                        print(otpControllers[1]);
                        if (value.isNotEmpty) {
                          if (index < 5) {
                            FocusScope.of(context)
                                .requestFocus(focusNodes[index + 1]);
                          } else {
                            FocusScope.of(context).unfocus();
                          }
                        } else if (value.isEmpty && index > 0) {
                          FocusScope.of(context)
                              .requestFocus(focusNodes[index - 1]);
                        }
                      },
                    ),
                  ),
                );
              }),
            ),
          ),
          Positioned(
              top: size.height * 0.33,
              child: SizedBox(
                width: size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Resend in 00:30',
                      style: TextStyle(
                          color: Color(0xffAAAAAA),
                          fontSize: 14,
                          fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              )),
          Positioned(
            top: size.height * 0.65,
            left: 0.9,
            child: SizedBox(
              width: size.width * 0.9,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(64),
                    onTap: () async {
                      final otpCode = getOTPValue();

                      if (otpCode.length != 6) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text("Please enter the full 6-digit code")),
                        );
                        return;
                      }

                      try {
                        final credential = PhoneAuthProvider.credential(
                          verificationId: widget.verificationId,
                          smsCode: otpCode,
                        );

                        final userCredential = await FirebaseAuth.instance
                            .signInWithCredential(credential);
                        final user = userCredential.user;

                        if (user != null) {
                          await FirebaseFirestore.instance
                              .collection('users')
                              .doc(user.uid)
                              .set({
                                
                            'type': 'user',
                            'uid': user.uid,
                            'name': widget.name,
                            'phone': widget.phone,
                            'location': widget.location,
                            'createdAt': FieldValue.serverTimestamp(),
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text("Account created successfully!")),
                          );

                          // Navigate to home or login
                          // Navigator.pushReplacement(context, ...);
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Verification failed: $e")),
                        );
                      }
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 64,
                      width: 64,
                      decoration: BoxDecoration(
                          color: Ccolor.primary,
                          borderRadius: BorderRadius.all(Radius.circular(64))),
                      child: Icon(
                        Icons.arrow_forward_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
