import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../theme/colors.dart';

class our_platforms extends StatelessWidget {
  our_platforms({Key? key}) ;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(3),
              boxShadow: [
                BoxShadow(
                  color: AppColor.shadowColor.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: Offset(1, 1), // changes position of shadow
                ),
              ],
            ),
           child: Image.asset('assets/images/playstore.png',height:60),
        ),
        SizedBox(
          width: 10,
        ),
        Container(
          height: 100,
          width: 100,
            decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(3),
            boxShadow: [
                BoxShadow(
                  color: AppColor.shadowColor.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: Offset(1, 1), // changes position of shadow
                ),
             ],
            ),
          child: Image.asset('assets/images/windowsStore.png',height:60),
        ),

        SizedBox(
          width: 10,
        ),
        Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(3),
              boxShadow: [
                  BoxShadow(
                  color: AppColor.shadowColor.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: Offset(1, 1), // changes position of shadow
                ),
              ],
          ),
        child: Image.asset('assets/images/web.jpg',height:60),
        ),
        SizedBox(
          width: 10,
        ),
          Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(3),
                  boxShadow: [
                      BoxShadow(
                      color: AppColor.shadowColor.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 1,
                      offset: Offset(1, 1), // changes position of shadow
                    ),
                  ],
              ),
            child: Image.asset('assets/images/appStore.jpg',height:60),
        ),
          SizedBox(
          width: 10,
        ),
          Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(3),
              boxShadow: [
                  BoxShadow(
                  color: AppColor.shadowColor.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: Offset(1, 1), // changes position of shadow
                ),
              ],
          ),
        child: Image.asset('assets/images/Mac.jpg',height: 60,),
        ),


      ],),
    );
  }


}




