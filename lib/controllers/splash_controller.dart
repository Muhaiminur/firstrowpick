import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:halftimepick/controllers/base_api_controller.dart';
import 'package:halftimepick/utils/shared_pref.dart';

import '../models/ConfigModel.dart';

class SplashController extends BaseApiController {
  final SharedPref sharedPref = SharedPref();
  RxInt currentBottom = 0.obs;
  RxString currentGame = "".obs;

  //RxInt selectedGameIndex = 0.obs;
  Rx<ConfigModel> configModel = ConfigModel().obs;

  String getname() {
    var a = currentGame.value;
    update();
    return a;
  }

  Future<ConfigModel?> getConfig() async {
    try {
      final response = await getDio()!.get("app-version");

      if (response.statusCode == 200 && response.data != null) {
        ConfigModel model = ConfigModel.fromJson(response.data);

        configModel.value = model;
        update();

        return model;   // ✅ return real model
      }

      return null;
    } on DioException catch (e) {
      print("API Error: ${e.message}");
      print("API Response: ${e.response}");

      return null;
    }
  }
}
