import 'package:flutter/material.dart';

class WellnessModuleController with ChangeNotifier {
  List<Map<String, dynamic>> screenlist = [
    {
      "screenimage": "assets/images/weight_loss_icon.png",
      "screenname": "Weight Loss",
    },
    {
      "screenimage": "assets/images/productivity_booster_icon.png",
      "screenname": "Productivity Booster",
    },
    {
      "screenimage": "assets/images/skin_improver_icon.png",
      "screenname": "Skin Improver",
    },
    {
      "screenimage": "assets/images/stress_reducer_icon.png",
      "screenname": "Stress Reducer",
    },
    {
      "screenimage": "assets/images/sleep_improver_icon.png",
      "screenname": "Sleep Improver",
    },
    {
      "screenimage": "assets/images/muscle_builder_icon.png",
      "screenname": "Muscle Builder",
    },
    {
      "screenimage":
          "assets/images/cheat_dashboard_icon.png", // exact image of cheat dashboard not same to other images
      "screenname": "Cheat Dashboard",
    },
  ];
}
