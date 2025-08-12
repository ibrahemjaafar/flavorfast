import 'package:flavorfast/ccolor.dart';
import 'package:flutter/material.dart';

class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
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
                'Forgot Password?',
                style: TextStyle(
                    color: Color(0xff181D2D),
                    fontSize: 22,
                    fontWeight: FontWeight.w500),
              )),
          Positioned(
              top: size.height * 0.15,
              left: size.width * 0.1,
              child: Text(
                'Enter your email address',
                style: TextStyle(
                    color: Color(0xffAAAAAA),
                    fontSize: 14,
                    fontWeight: FontWeight.w400),
              )),
          Positioned(
            top: size.height * 0.24,
            left: size.width * 0.1,
            right: size.width * 0.1,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey.shade300,
                    width: 1.0,
                  ),
                ),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Phone Number',
                  hintStyle: TextStyle(
                    color: Color(0xffC1C7D0),
                    fontSize: 16,
                  ),
                  prefixIcon: Container(
                    width: 60,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          child: Icon(
                            Icons.phone_iphone,
                            color: Color(0xff001833),
                            size: 22,
                          ),
                        ),
                        SizedBox(width: 4),
                        Container(
                          width: 1,
                          height: 30,
                          color: Color(0xffC1C7D0),
                        ),
                      ],
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 16),
                ),
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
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
                    onTap: () {},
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
