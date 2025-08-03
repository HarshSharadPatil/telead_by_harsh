import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:telead_by_harsh/constants/colors.dart';
import 'package:telead_by_harsh/constants/static_size.dart';
import 'package:telead_by_harsh/view/signIn.dart';

class FillYourProfile extends StatelessWidget {
  const FillYourProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteSecondary,
      body: Padding(
        padding:  EdgeInsets.only(top: StaticSize.h(50, context),bottom: StaticSize.h(30, context),right: StaticSize.h(20, context),left: StaticSize.h(20, context)),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(Icons.arrow_back,size: 30,),
                SizedBox(width:StaticSize.w(10, context),),
                Text("Fill Your Profile",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),)
              ],
            ),
            SizedBox(height: StaticSize.h(20, context),),
            Stack(
              children: [
                CircleAvatar(
                  radius: 50,
                  foregroundImage: AssetImage("assets/Profile.png"),
                ),
                Positioned(
                  bottom: StaticSize.h(0, context),
                  right: StaticSize.w(0, context),
                  child: Container(
                    height: StaticSize.h(40, context),
                    width: StaticSize.w(40, context),
                    decoration: BoxDecoration(
                      color:Colors.green,
                      shape: BoxShape.circle
                    ),
                    child: Icon(Icons.add_a_photo_sharp)),
                )
              ],
            ),
            SizedBox(height: StaticSize.h(30, context),),
            SizedBox(
              height: StaticSize.h(60, context),
              child: Card(
                color: Colors.white,
                elevation: 3,
                
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: TextField(
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text("   Full Name",),
                      labelStyle: TextStyle(fontSize: 20)
                      
                     
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: StaticSize.h(10, context),),
            SizedBox(
              height: StaticSize.h(60, context),
              child: Card(
                color: Colors.white,
                elevation: 3,
                
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: TextField(
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text("   Nick Name",),
                      labelStyle: TextStyle(fontSize: 20)
                      
                     
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: StaticSize.h(10, context),),
            SizedBox(
              height: StaticSize.h(60, context),
              child: Card(
                color: Colors.white,
                elevation: 3,
                
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: TextField(
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text("Birth date",),
                      labelStyle: TextStyle(fontSize: 20),
                      prefixIcon: Icon(Icons.date_range_outlined) 
                     
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: StaticSize.h(10, context),),
            SizedBox(
              height: StaticSize.h(60, context),
              child: Card(
                color: Colors.white,
                elevation: 3,
                
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: TextField(
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text("Email",),
                      labelStyle: TextStyle(fontSize: 20),
                      prefixIcon: Icon(Icons.email_outlined) 
                     
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: StaticSize.h(10, context),),
            SizedBox(
              height: StaticSize.h(60, context),
              child: Card(
                color: Colors.white,
                elevation: 3,
                
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: TextField(
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text("Number",),
                      labelStyle: TextStyle(fontSize: 20),
                      prefixIcon: Icon(Icons.email_outlined) 
                     
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: StaticSize.h(10, context),),
            SizedBox(
              height: StaticSize.h(60, context),
              child: Card(
                color: Colors.white,
                elevation: 3,
                
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: TextField(
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text("gender",),
                      labelStyle: TextStyle(fontSize: 20),
                      prefixIcon: Icon(Icons.email_outlined) 
                     
                    ),
                  ),
                ),
              ),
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
                                Text("Continue",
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
                      ),),
          ],
        ),
      ),
    );
  }
}