import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wellness_module/helpers/appcolors.dart';
import 'package:wellness_module/helpers/size_extension.dart';

class GridviewCard extends StatelessWidget {
  final String screenimage;
  final String screenname;
  const GridviewCard({
    super.key,
    required this.screenname,
    required this.screenimage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 138,
      width: 161,
      //  margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 31,
            backgroundColor:
                AppColors.circlecolor, // in figma color is not found
            child: Image.asset(
              screenimage,
              height: 43,
              width: 50,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 20),
          Text(
            screenname,
            style: GoogleFonts.roboto(
              color: AppColors.headingcolor,
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
