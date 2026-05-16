import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/core/utils/app_colors.dart';

import '../../core/utils/app_assets.dart';
import '../../core/utils/app_routes.dart';
import '../../core/utils/app_styles.dart';

class IntroductionScreen extends StatelessWidget {
  static final String routeName = AppRoutes.introductionRoute;


  const IntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F1117),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),

              /// Top Image
              Center(
                child: Image.asset(AppAssets.imgIntro,width:250.w ,),
              ),

              const Spacer(),

              /// Title
              AutoSizeText(
                "السلام عليك \n  تواصل مع اصدقائك في جميع أنحاءالعالم بسرية تامة",
                textAlign: TextAlign.right,
                maxLines: 4,
                style: AppStyles.medium24Category,
              )
              ,

              const Spacer(),

              /// Button
              SizedBox(
                width: double.infinity,
                height: 58,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color(0xff448976),
                        Color(0xff95EDC5),
                      ],
                    ),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.registerRoute);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: Text(
                      "ابدأ الآن",
                      style: AppStyles.medium18White.copyWith(
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}