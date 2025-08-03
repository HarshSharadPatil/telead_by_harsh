import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:telead_by_harsh/constants/colors.dart';
import 'package:telead_by_harsh/constants/static_size.dart';
import 'package:telead_by_harsh/provider/intro.controller.dart';
import 'package:telead_by_harsh/view/letYouInpage.dart';

class IntroScreen extends StatelessWidget {
   IntroScreen({super.key});
  List pageviewdata=[{
    "title":"Online Learning",
    "subtitle":"We Provide Classes Online Classes and Pre Recorded Leactures.!",
  },
  {"title":"Learn from Anytime",
   "subtitle":"Booked or Same the Lectures for Future"
  },
  {"title":"Get Online Certificate",
  "subtitle":"Analyse your scores and Track your results"}

  ];
  
  PageController controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteSecondary,
      body: Padding(
        padding:  EdgeInsets.only(top: StaticSize.h(94, context),bottom: StaticSize.h(20, context),),
        child: Column(
          children: [
            
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                
                GestureDetector(
                  onTap: () {

                  },
                  child: Text("Skip",
                    style: TextStyle(
                      fontSize: StaticSize.h(20, context),
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),),
                ),
                 SizedBox(width: StaticSize.w(20, context),),
              ],
            ),
              Expanded(
                child: PageView.builder(
                  controller: controller,
                itemCount: pageviewdata.length,
                onPageChanged: (value) {
                  context.read<IntroProvider>().setPage(value);
                },
                  itemBuilder: (context,i){
                
                  return Padding(
                    padding:  EdgeInsets.only(top: StaticSize.h(300, context)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                    
                      children: [
                        Text(pageviewdata[i]["title"],
                          style: TextStyle(
                            fontSize: StaticSize.h(24, context),
                            color:  AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          )),
                          Center(
                            child: Text(pageviewdata[i]["subtitle"],
                            style: TextStyle(
                              
                              fontSize: 14,
                              color:  AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,),
                          )
                      ],
                    ),
                  );
                }),
              ),
           
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothIndicator(offset: context.watch<IntroProvider>().currentPage.toDouble(), count: pageviewdata.length, size:Size(50, 50), effect: WormEffect(
                    dotHeight: StaticSize.h(10, context),
                    dotWidth: StaticSize.w(10, context),
                    activeDotColor: AppColors.DarkBlue,
                    dotColor: AppColors.whiteTertiary,
                  )),
                  context.watch<IntroProvider>().currentPage == 2 ? GestureDetector(
                    onTap: () {
                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Letyouinpage(),));
                    },
                    child: Container(
                      width: StaticSize.w(150, context),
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text("Get Started",
                            style: TextStyle(
                              fontSize: StaticSize.h(16, context),
                              color: AppColors.white,
                              fontWeight: FontWeight.w500,
                            )),
                            Container(
                              height: StaticSize.h(40, context),
                              width: StaticSize.w(40, context),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                shape: BoxShape.circle,
                                
                              ),
                              child: Icon(Icons.arrow_forward, color: AppColors.DarkBlue, size: StaticSize.h(40, context), )),
                        ],
                      ),
                    ),
                  ):
                  ElevatedButton(onPressed: (){
                    context.read<IntroProvider>().nextPage(controller, pageviewdata.length);
                  }, 
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(StaticSize.h(10, context)),
                      backgroundColor: AppColors.DarkBlue,
                      shadowColor: Colors.black54,
                      elevation: 5,
                    ),
                    child: Icon(Icons.arrow_forward, color: AppColors.white, size: StaticSize.h(40, context),),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}