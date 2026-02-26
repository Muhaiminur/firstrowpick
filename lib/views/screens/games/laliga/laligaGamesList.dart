import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:halftimepick/controllers/events_controller.dart';
import 'package:halftimepick/controllers/themeController.dart';
import 'package:halftimepick/views/screens/games/scoreItem.dart';
import 'package:url_launcher/url_launcher.dart';

class LaligaGamesList extends StatelessWidget {
  const LaligaGamesList({
    super.key,
    required this.themeController,
  });

  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (controller) {
      return controller.laligaEventloading.value
          ? controller.laligagamedata.isNotEmpty
              ? ListView.separated(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  primary: false,
                  separatorBuilder: (context, index) {
                    return const SizedBox(
                      height: 5,
                    );
                  },
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                        child: ScoreItem(
                      item: controller.laligagamedata.elementAt(index),
                    ));
                  },
                  itemCount: controller.laligagamedata.length,
                )
              : Center(
                  heightFactor: 3,
                  child: InkWell(
                    onTap: () async {
                      final Uri url = Uri.parse("https://firstrowpick.com");
                      await launchUrl(url,
                          mode: LaunchMode.externalApplication);
                    },
                    child: Text(
                      "Go to FirstRowPick.Com",
                      style: TextStyle(
                        fontSize: 18,
                        color: themeController.isDarkMode.value
                            ? Colors.white
                            : Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                )
          : Center(
              heightFactor: 3,
              child: CupertinoActivityIndicator(
                  color: themeController.isDarkMode.value
                      ? Colors.white
                      : Colors.grey),
            );
    });
  }
}
