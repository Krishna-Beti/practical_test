
String getAuthorizationHeader() {
  // final accessToken = PrefUtils().getAuthToken().toString();
  // return accessToken.isNotEmpty ? 'Bearer $accessToken' : '';
  return "";
}

Future<String> saveAndGetDeviceId() async {
  // String uuid = await FlutterUdid.udid;
  // PrefUtils().saveDeviceUUID(uuid);
  // return PrefUtils().getDeviceUUID();
  return "";
}

Future<String> saveAndGetFcmToken() async {
  // String? token = await FirebaseMessaging.instance.getToken();
  // PrefUtils().saveFCMToken(token ?? "");
  // return PrefUtils().getFcmToken();
  return "";
}

