import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flavorfast/Auth/forgotpass.dart';
import 'package:flavorfast/Auth/signup.dart';
import 'package:flavorfast/bloc/auth/auth_bloc.dart';
import 'package:flavorfast/bloc/auth/auth_event.dart';
import 'package:flavorfast/bloc/auth/auth_state.dart';

import 'package:flavorfast/ccolor.dart';
import 'package:flavorfast/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  bool isLoading = false;
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return BlocProvider(
      create: (_) =>
          AuthBloc(FirebaseAuth.instance, FirebaseFirestore.instance),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            setState(() => isLoading = true);
          } else {
            setState(() => isLoading = false);
          }

          if (state is AuthSuccess) {
            Navigator.push(
              context,
              CupertinoPageRoute(builder: (_) => BottomNavigation()),
            );
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("Login successful")));
          }

          if (state is AuthFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Scaffold(
              body: Stack(
                children: [
                  Positioned(
                    top: size.height * 0.03,
                    child: SizedBox(
                      width: size.width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            width: size.width * 0.3,
                            height: size.width * 0.3,
                            'assets/images/logo.svg',
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: size.height * 0.22,
                    left: size.width * 0.1,
                    child: Text(
                      'Sign in',
                      style:
                          TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
                    ),
                  ),
                  Positioned(
                    top: size.height * 0.3,
                    left: size.width * 0.1,
                    child: Text(
                      'Welcome to FlavorFast',
                      style: TextStyle(fontSize: 14, color: Color(0xffAAAAAA)),
                    ),
                  ),
                  Positioned(
                    top: size.height * 0.35,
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
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: 'Email',
                          hintStyle: TextStyle(
                            color: Color(0xffC1C7D0),
                            fontSize: 16,
                          ),
                          prefixIcon: SizedBox(
                            width: 60,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 12),
                                  child: Icon(
                                    Icons.email_outlined,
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
                    top: size.height * 0.45,
                    left: size.width * 0.1,
                    right: size.width * 0.1,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xffC1C7D0),
                            width: 1.0,
                          ),
                        ),
                      ),
                      child: TextField(
                        controller: passController,
                        obscureText: !_isPasswordVisible,
                        decoration: InputDecoration(
                          hintText: 'Password',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 16,
                          ),
                          prefixIcon: SizedBox(
                            width: 60,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 12),
                                  child: Icon(
                                    Icons.lock_outline,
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
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: Color(0xff001833),
                              size: 22,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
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
                    top: size.height * 0.55,
                    child: SizedBox(
                      width: size.width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  CupertinoPageRoute(
                                    builder: (context) => Forgotpassword(),
                                  ));
                            },
                            child: Text(
                              'Forgot Password?',
                              style: TextStyle(color: Color(0xff3B82F6)),
                            ),
                          ),
                        ],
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
                            onTap: () {
                              final email = emailController.text.trim();
                              final password = passController.text.trim();

                              if (email.isEmpty || password.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content:
                                          Text("Please fill in all fields")),
                                );
                                return;
                              }

                              if (password.length < 8) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          "Password must be at least 8 characters")),
                                );
                                return;
                              }

                              context
                                  .read<AuthBloc>()
                                  .add(SignInRequested(email, password));
                            },
                            child: Container(
                              alignment: Alignment.center,
                              height: 64,
                              width: 64,
                              decoration: BoxDecoration(
                                color: Ccolor.primary,
                                borderRadius: BorderRadius.circular(64),
                              ),
                              child: Icon(Icons.arrow_forward_outlined,
                                  color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: size.height * 0.8,
                    left: size.width * 0.1,
                    child: Row(
                      children: [
                        Text('New member?'),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                CupertinoPageRoute(
                                  builder: (context) => Signup(),
                                ));
                          },
                          child: Text(
                            'Sign up',
                            style: TextStyle(color: Color(0xff3B82F6)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isLoading)
                    Container(
                      color: Colors.black45,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
