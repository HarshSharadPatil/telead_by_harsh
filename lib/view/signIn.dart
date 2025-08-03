import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:telead_by_harsh/constants/colors.dart';
import 'package:telead_by_harsh/constants/static_size.dart';
import 'package:telead_by_harsh/view/fill_your_profile.dart';
import 'package:telead_by_harsh/view/sign.Up.dart';

class Signin extends StatelessWidget {
  const Signin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteSecondary,
      body: Padding(
        padding:  EdgeInsets.only(left: StaticSize.h(35, context),right: StaticSize.h(35, context)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: StaticSize.h(80, context),),
            Center(
              child: Image.asset(
                "assets/Signup.png",
                width: MediaQuery.of(context).size.width * 0.7,
              ),
            ),
            const SizedBox(height: 40),
            Text(
              "Getting Started.!",
              style: TextStyle(
                fontSize: StaticSize.h(20, context),
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold
              ),
              
            ),
            SizedBox(height: StaticSize.h(10, context),),
            Text("Create an Account to Continue your allCourses",
            ),
            SizedBox(height: StaticSize.h(20, context),),
            Card(
              color: AppColors.whiteSecondary,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  label: Text("Email"),
                  prefixIcon: Icon(Icons.email_outlined, color: AppColors.textPrimary),
                ),
              ),
            ),
            SizedBox(height: StaticSize.h(10, context),),
            Card(
              color: AppColors.whiteSecondary,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                keyboardType: TextInputType.numberWithOptions(),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  label: Text("Password"),
                  
                  prefixIcon: Icon(Icons.lock_outline, color: AppColors.textPrimary),
                ),
              ),
            ),
            SizedBox(height: StaticSize.h(10, context),),
            Row(
              children: [
                Image.asset("assets/greenIcon_of_signup.png",
                  height: StaticSize.h(20, context),
                  width: StaticSize.w(20, context),
                ),
                SizedBox(width: StaticSize.w(10, context),),
                Text("Agree to Terms & Conditions",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: StaticSize.h(12, context),
                  ),
                ),
              ],
            ),
            SizedBox(height: StaticSize.h(20, context),),
             GestureDetector(
                      onTap: () {
                       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Signin(),));
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(StaticSize.h(25, context)),
                        ),
                        color: AppColors.DarkBlue,
                        
                        child: Container(
                          width: StaticSize.w(320, context),
                          height: StaticSize.h(50, context),
                          
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                            child: Row(
                              
                              children: [
                                SizedBox(width: StaticSize.w(80, context),),
                                Text("Sign up",
                                  style: TextStyle(
                                    fontSize: StaticSize.h(18, context),
                                    color: AppColors.whiteSecondary,
                                    fontWeight: FontWeight.w500,
                                  )),
                                  SizedBox(width: StaticSize.wp(0.2, context),),
                                  Container(
                                    height: StaticSize.h(40, context),
                                    width: StaticSize.w(40, context),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      
                                    ),
                                    child: Icon(Icons.arrow_forward, color: AppColors.DarkBlue, size: StaticSize.h(27, context), )),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

            SizedBox(height: StaticSize.h(20, context),),
            Center(
              child: Text("Or Continue With",
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: StaticSize.h(16, context),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: StaticSize.h(10, context),),
            Row( 
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/googleLogo.png",
                 
                ),
                SizedBox(width: StaticSize.w(30, context),),
                Column(
                  children: [
                    Image.asset( "assets/appleLogo.png",
                     
                    ),
                    SizedBox(height: StaticSize.h(18, context),),
                  ],
                ),
              ],
            ),
            SizedBox(height: StaticSize.h(30, context),),
            Center(
              child: Text.rich(
                TextSpan(
                  text: "Already have an Account?",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: StaticSize.h(16, context),
                    fontWeight: FontWeight.w500,

                  ),
                  children: [
                    TextSpan(
                      text: " SIGN IN",
                      style: TextStyle(
                        color: AppColors.DarkBlue,
                        fontSize: StaticSize.h(16, context),
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = (){
                       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FillYourProfile()));
                      }
                    )
                  ]
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
