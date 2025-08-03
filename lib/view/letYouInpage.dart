import 'package:flutter/material.dart';
import 'package:telead_by_harsh/constants/colors.dart';
import 'package:telead_by_harsh/constants/static_size.dart';
import 'package:telead_by_harsh/view/signIn.dart';

class Letyouinpage extends StatelessWidget {
  const Letyouinpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteSecondary,
      body: Padding(
        padding:  EdgeInsets.only(bottom: StaticSize.h(30, context)),
        child: Column(
          
          children: [
            SizedBox(height: StaticSize.h(370, context)),
            Center(child: Text("Let’s you in",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold),)),
            SizedBox(height: StaticSize.h(30, context)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/googleLogo.png",
                  height: StaticSize.h(40, context),
                  width: StaticSize.w(40, context),
                ),
                Text("Continue with Google",style: TextStyle( color:AppColors.textPrimary ,  fontSize: 16,fontWeight: FontWeight.w500),),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/appleLogo.png",
                  height: StaticSize.h(40, context),
                  width: StaticSize.w(40, context),
                ),
                Text("Continue with Apple",style: TextStyle( color:AppColors.textPrimary ,  fontSize: 16,fontWeight: FontWeight.w500),),
              ],
            ),
            SizedBox(height: StaticSize.h(40, context)),
            Text("(or)",style: TextStyle( color:AppColors.textPrimary ,  fontSize: 16,fontWeight: FontWeight.w500),),
            SizedBox(height: StaticSize.h(25, context)),
            GestureDetector(
                      onTap: () {
                       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Signin(),));
                      },
                      child: Card(
                        child: Container(
                          width: StaticSize.w(320, context),
                          height: StaticSize.h(50, context),
                          decoration: BoxDecoration(
                            color: AppColors.DarkBlue,
                        
                            
                            boxShadow: <BoxShadow>[
                                      BoxShadow(
                                        color: Colors.black54,
                                        spreadRadius: 1,
                                        blurRadius: 10,
                                      )
                                    ],
                            borderRadius: BorderRadius.circular(StaticSize.h(25, context)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Sign In with Your Account",
                                  style: TextStyle(
                                    fontSize: StaticSize.h(16, context),
                                    color: AppColors.whiteSecondary,
                                    fontWeight: FontWeight.w500,
                                  )),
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
            SizedBox(height: StaticSize.h(25, context)),
               Text.rich(
                TextSpan(
                  text: "Don’t have an Account?",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: StaticSize.h(16, context),
                    fontWeight: FontWeight.w500,
                  ),
                  children: [
                    TextSpan(
                      text: "Sign Up",
                      style: TextStyle(
                        color: AppColors.DarkBlue,
                        fontSize: StaticSize.h(16, context),
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ])
                
               )
        
          ],
        ),
      ),
    );
  }
}