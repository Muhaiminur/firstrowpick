import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:halftimepick/controllers/home_controller.dart';
import 'package:halftimepick/controllers/splash_controller.dart';
import 'package:halftimepick/utils/colors.dart';
import 'package:halftimepick/utils/routes.dart';
import 'package:halftimepick/utils/shared_pref.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/ConfigModel.dart';

class Splash extends StatefulWidget {
  const Splash({Key? key}) : super(key: key);

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  final SplashController controller =
      Get.put(SplashController(), permanent: true);

  final SharedPref sharedPref = SharedPref();

  final HomeController homeController =
      Get.put(HomeController(), permanent: true);

  @override
  void initState() {
    super.initState();

    /// wait until UI builds
    WidgetsBinding.instance.addPostFrameCallback((_) {
      versionCheck(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProjectColors.primaryColor,
      body: GetBuilder<SplashController>(
        builder: (controller) {
          return Center(
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Image.asset(
                "assets/images/splash.png",
                fit: BoxFit.fill,
              ),
            ),
          );
        },
      ),
    );
  }

  /// Navigate to landing page
  Future<void> navigatePage(BuildContext context, bool loggedInCheck) async {
    Get.offAllNamed(landingpage);
  }

  /// Version check from API
  Future<void> versionCheck(BuildContext context) async {
    final PackageInfo info = await PackageInfo.fromPlatform();
    int currentVersion = int.parse(info.buildNumber);

    try {
      final ConfigModel? value = await controller.getConfig();

      /// If widget disposed stop execution
      if (!mounted) return;

      if (value != null && value.code != null) {
        int serverVersion = int.tryParse(value.code ?? "0") ?? 0;

        print("Current Version: $currentVersion");
        print("Server Version: $serverVersion");

        if (serverVersion > currentVersion) {
          _showVersionDialog(
            context,
            value.forceUpdate ?? false,
            false,
          );
        } else {
          navigatePage(context, false);
        }
      } else {
        print("Config null");
        navigatePage(context, false);
      }
    } catch (e) {
      print("Version check error: $e");
      navigatePage(context, false);
    }
  }

  /// Update dialog
  Future<void> _showVersionDialog(
      BuildContext c, bool forceUpdate, bool loggedInCheck) async {
    if (!mounted) return;

    await showDialog(
      context: c,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: ProjectColors.white,
          title: const Text(
            "New Update Available",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ProjectColors.primaryColor,
              fontSize: 20,
            ),
          ),
          content: const Text(
            "There is a newer version available. Please update it.",
            textAlign: TextAlign.center,
          ),
          actions: [
            Row(
              children: [
                /// Later button
                if (!forceUpdate)
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(ctx);
                        navigatePage(c, loggedInCheck);
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(34),
                          border: Border.all(
                            width: 1,
                            color: ProjectColors.black1,
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.close,
                                size: 20, color: ProjectColors.black1),
                            SizedBox(width: 4),
                            Text("Later"),
                          ],
                        ),
                      ),
                    ),
                  ),

                if (!forceUpdate) const SizedBox(width: 10),

                /// Update button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      openStorePage();
                    },
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(34),
                        border: Border.all(
                          width: 1,
                          color: ProjectColors.primaryColor,
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check,
                              size: 20, color: ProjectColors.primaryColor),
                          SizedBox(width: 4),
                          Text(
                            "Update",
                            style: TextStyle(color: ProjectColors.primaryColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }

  /// Open Play Store / App Store
  Future<void> openStorePage() async {
    const androidUrl = "market://details?id=asia.ifarmer.investor";
    const androidWebUrl =
        "https://play.google.com/store/apps/details?id=asia.ifarmer.investor";

    const iosUrl = "https://apps.apple.com/app/id1517599779";

    if (Platform.isAndroid) {
      if (await canLaunchUrl(Uri.parse(androidUrl))) {
        await launchUrl(Uri.parse(androidUrl));
      } else {
        await launchUrl(Uri.parse(androidWebUrl));
      }
    } else if (Platform.isIOS) {
      await launchUrl(Uri.parse(iosUrl));
    }
  }
}
