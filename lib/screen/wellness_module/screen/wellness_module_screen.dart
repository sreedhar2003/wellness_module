import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:wellness_module/helpers/appcolors.dart';
import 'package:wellness_module/helpers/screen_config.dart';
import 'package:wellness_module/helpers/size_extension.dart';
import 'package:wellness_module/screen/wellness_module/controller/wellness_module_controller.dart';
import 'package:wellness_module/screen/wellness_module/widget.dart/gridviewcard.dart';

class WellnessModuleScreen extends StatefulWidget {
  const WellnessModuleScreen({super.key});

  @override
  State<WellnessModuleScreen> createState() => _WellnessModuleScreenState();
}

class _WellnessModuleScreenState extends State<WellnessModuleScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WellnessModuleController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: AppColors.black,
          ),
        ),
        title: Center(
          child: Text(
            "Wellness Modules",
            style: GoogleFonts.roboto(
              color: AppColors.black,
              fontSize: 17.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.1,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: provider.screenlist.length,
                itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    // add navigation in list
                  },
                  child: GridviewCard(
                    screenimage: provider.screenlist[index]["screenimage"],
                    screenname: provider.screenlist[index]["screenname"],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
