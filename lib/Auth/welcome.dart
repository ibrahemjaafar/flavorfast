import 'package:flavorfast/Auth/signin.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
        child: Scaffold(
      //         body: Stack(
      //   children: [
      //     Positioned(
      //         top: size.height * 0.3,
      //         child: SvgPicture.asset(
      //           'assets/images/fulllogo.svg',
      //           fit: BoxFit.contain,
      //         )),
      //     Positioned(
      //         top: size.height * 0.5,
      //         left: size.width * 0.23,
      //         child: Column(
      //           children: [
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.center,
      //               // crossAxisAlignment: CrossAxisAlignment.center,
      //               children: [
      //                 SizedBox(
      //                   width: size.width * 0.55,
      //                   child: Flexible(
      //                       child: Text(
      //                     'Feel yourself like a barista!',
      //                     textAlign: TextAlign.center,
      //                     style: TextStyle(fontSize: 28),
      //                   )),
      //                 ),
      //               ],
      //             ),
      //             Text(
      //               'Magic food order.',
      //               textAlign: TextAlign.center,
      //               style: TextStyle(fontSize: 18, color: Ccolor.grey),
      //             ),
      //           ],
      //         )),
      //     Positioned(
      //       top: 699,
      //       child: InkWell(
      //         borderRadius: BorderRadius.circular(64),
      //         onTap: () {},
      //         child: Container(
      //           alignment: Alignment.center,
      //           height: 64,
      //           width: 64,
      //           decoration: BoxDecoration(
      //               color: Ccolor.primary,
      //               borderRadius: BorderRadius.all(Radius.circular(64))),
      //           child: Icon(
      //             Icons.arrow_forward_outlined,
      //             color: Colors.white,
      //           ),
      //         ),
      //       ),
      //     )
      //   ],
      // ),
      body: Column(
        children: [
          SizedBox(
            height: size.height * 0.3,
          ),
          SvgPicture.asset(
            'assets/images/fulllogo.svg',
            fit: BoxFit.contain,
          ),
          SizedBox(
            height: size.height * 0.03,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: size.width * 0.55,
                child: Flexible(
                    child: Text(
                  'Feel yourself like a barista!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28),
                )),
              ),
            ],
          ),
          Text(
            'Magic food order.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Ccolor.grey),
          ),
          SizedBox(
            height: size.height * 0.03,
          ),
          Row(
            children: [
              Expanded(child: SizedBox()),
              InkWell(
                borderRadius: BorderRadius.circular(64),
                onTap: () {
                  Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => Signin(),
                      ));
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
              SizedBox(
                width: 45,
              )
            ],
          )
        ],
      ),
    ));
  }
}
