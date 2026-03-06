class ConfigModel {
/*
{
  "app_version": "5.0.5",
  "force_update": true,
  "code": 140
}
*/

  String? appVersion;
  bool? forceUpdate;
  String? code;

  ConfigModel({
    this.appVersion,
    this.forceUpdate,
    this.code,
  });
  ConfigModel.fromJson(Map<String, dynamic> json) {
    appVersion = json['app_version']?.toString();
    forceUpdate = json['force_update'];
    code = json['code']?.toString();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['app_version'] = appVersion;
    data['force_update'] = forceUpdate;
    data['code'] = code;
    return data;
  }
}
