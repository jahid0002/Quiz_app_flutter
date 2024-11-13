class ApiUrl {
  static const String baseUrl = "http://192.168.12.100:5005/v1";
  static const String imageUrl = "http://192.168.12.100:5005";
  // server url : http://115.127.156.14:5002/api/v1
  // local url : http://192.168.12.31:5003/api/v1
//========================= Authentication =========================

  static const String login = "/auth/login";
  static const String forgotPassword = "/auth/forget-password/send-otp";
  static const String otp = "/auth/verify-otp";
  static const String userVerify = "/auth/verify-email";
  static const String forgotCreateNewPassword = "/auth/reset-password";
  static const String signUp = "/user/create";
  static const String createNewPassword = "/auth/change-password";
  static const String privacyPolicy = "/privacy-policy/retrive";
  static const String termsCondition = "/terms-condition/retrive";
  static const String infoRetrieve = "/info/retrive/all";
 // static const String updateProfile = "/user/update";
  ///============= Profile Apis ===============
  static String getUserProfile({required String userId}) => "/user/$userId";
  static String updateProfile({required String userId}) => "/user/update/$userId";
  static String friendSearch({required String userId,
    required String fullName,
    required String country,
    required String university,
    required String profession}) => "/user/search/$userId/$fullName/$country$university/$profession";

//=============================== Home =============================

//========================= Profile =========================
}