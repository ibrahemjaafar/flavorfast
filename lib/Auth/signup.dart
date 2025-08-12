import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flavorfast/Auth/signin.dart';
import 'package:flavorfast/bloc/signup/signup_bloc.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isLoading = false;

  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return BlocProvider(
        create: (_) => SignupBloc(),
        child: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                child: IntrinsicHeight(
                  child: Stack(
                    children: [
                      Positioned(
                        top: size.height * 0.01,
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
                          top: size.height * 0.15,
                          left: size.width * 0.1,
                          child: Text(
                            'Sign up',
                            style: TextStyle(
                                fontWeight: FontWeight.w500, fontSize: 22),
                          )),
                      Positioned(
                        top: size.height * 0.20,
                        left: size.width * 0.1,
                        child: Text(
                          'Create an account here',
                          style:
                              TextStyle(fontSize: 14, color: Color(0xffAAAAAA)),
                        ),
                      ),
                      Positioned(
                        top: size.height * 0.23,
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
                            controller: _nameController,
                            decoration: InputDecoration(
                              hintText: 'Name',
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
                                        Icons.person_outline,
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
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 16),
                            ),
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: size.height * 0.3,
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
                            controller: _locationController,
                            decoration: InputDecoration(
                              hintText: 'Address',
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
                                        Icons.location_on_outlined,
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
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 16),
                            ),
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: size.height * 0.37,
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
                            controller: _emailController,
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
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 16),
                            ),
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: size.height * 0.44,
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
                            controller: _phoneController,
                            decoration: InputDecoration(
                              hintText: 'Phone Number',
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
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 16),
                            ),
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: size.height * 0.51,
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
                            controller: _passwordController,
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
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 16),
                            ),
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                          top: size.height * 0.59,
                          child: SizedBox(
                            width: size.width,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                    onPressed: () {},
                                    child: Text(
                                        'By signing up you agree with our Terms of Use',
                                        style: TextStyle(
                                            color: Color(0xff3B82F6)))),
                              ],
                            ),
                          )),
                      // ... your existing Positioned widgets unchanged
                      Positioned(
                        top: size.height * 0.65,
                        left: 0.9,
                        child: SizedBox(
                          width: size.width * 0.9,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              BlocConsumer<SignupBloc, SignupState>(
                                listener: (context, state) {
                                  if (state is SignupFailure) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(state.error)),
                                    );
                                  } else if (state is SignupSuccess) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "Account created! Please verify your email before signing in.")),
                                    );
                                    Navigator.pushReplacement(
                                      context,
                                      CupertinoPageRoute(
                                          builder: (context) => const Signin()),
                                    );
                                  }
                                  if (state is SignupLoading) {
                                    setState(() => isLoading = true);
                                  } else {
                                    setState(() => isLoading = false);
                                  }
                                },
                                builder: (context, state) {
                                  // if (state is SignupLoading) {
                                  // //   return const SizedBox(
                                  // //     height: 64,
                                  // //     width: 64,
                                  // //     child: Center(child: CircularProgressIndicator()),
                                  // //   );
                                  // // }
                                  return InkWell(
                                    borderRadius: BorderRadius.circular(64),
                                    onTap: () async {
                                   final Position userPosition = await _determinePosition();

                                      context
                                          .read<SignupBloc>()
                                          .add(SignupSubmitted(
                                            name: _nameController.text,
                                            location:GeoPoint(userPosition.latitude, userPosition.longitude),
                                            email: _emailController.text,
                                            password: _passwordController.text,
                                            phone: _phoneController.text,
                                            address: _locationController.text

                                          ));
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 64,
                                      width: 64,
                                      decoration: BoxDecoration(
                                        color: Ccolor.primary,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(64)),
                                      ),
                                      child: const Icon(
                                        Icons.arrow_forward_outlined,
                                        color: Colors.white,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      // rest of your UI: e.g. bottom text for existing users
                      Positioned(
                        top: size.height * 0.8,
                        left: size.width * 0.1,
                        child: Row(
                          children: [
                            const Text('Already a member?'),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  CupertinoPageRoute(
                                    builder: (context) => const Signin(),
                                  ),
                                );
                              },
                              child: const Text(
                                'Sign in',
                                style: TextStyle(color: Color(0xff3B82F6)),
                              ),
                            )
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
              ),
            ),
          ),
        ));
  }
  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
