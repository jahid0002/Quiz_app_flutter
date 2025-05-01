class ApiUrl {
  static const String baseUrl = "https://api.medroyale.net/v1"; 
  static const String imageUrl = "https://api.medroyale.net/v1/";
  static  String socketUrl({required String id}) => "https://api.medroyale.net?userId=$id";
  // server url : https://api.medroyale.net/v1
  // local url : http://192.168.12.100:5005/v1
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
  static String updateProfileImage({required String userId}) => "/user/update/profile-picture/$userId";
  static String getReviewMode({required String userId}) => "/review-mode/user/intervals/$userId"; 
  //================================ Friend Apis ================================
  static String friendSearch({required String cetagory, required String query}) => "/user/search?$cetagory=$query";
  static String getAllFriends({required String id,}) => "/friend/retrive/$id";  
  static String addFriend = "/friend/add"; //add friend
  //================================== Quiz Apis ================================
  static String playFriend = "/quiz/init-quiz/play-friend";// Play Friend      
  static String playRandom = "/quiz/init-quiz/one-vs-one"; // Play Random 
  static String playRandomRematch = "/quiz/init-rematch/one-vs-one"; // Play Random rematch 
  static String endQuiz = "/quiz/back-to-home"; //back to home 

  
  //=========================== Leaderboard =========================== 

  static String getLeaderboard({required String period}) => "/leaderboard/retrive?period=$period";   // get Leaderboard   
  static String getLeaderboardMessage = "/leaderboard/message/retrive";

  //============================== Submit Quiz ============================== 

 static String submitQuiz = "/quiz-session/create";    

 //================== Resend Match ========================== 
  
  static String resendMatch({required String userId}) => "/match-history/retrive/$userId"; 

  //========================== Question History ==============================   


   static String questionHistory({required String userId}) => "/question-history/retrive/$userId";   
   static String questionHistoryCorrectAndIncorrect({required String userId, required bool type}) => "/question-history/retrive/$userId/?isCurrect=$type";      

   static String deleteReviwMode = "/review-mode/user/remove-question/"; //delete review mode  
   static String updateReviewMode({required String userId}) => "/review-mode/settings/intervals/user/$userId";// update review mode

  //==================================== Add Review Mode ================================      
   

  static String addReviewMode = "/review-mode/question/add";//add review mode    
  static String submitReviewMode = "/review-mode/question/submit";
  static String getReviewModeQuestion({required String userId, required String condition}) => "/review-mode/questions/retrive/$userId?condition=$condition";
   
  //========================================= Cetagories ===============================     

  static String getCetagories = "/speciality/retrive/all";   


  //=================================== Get Country List =======================   


  static String getCountryList = "/country/retrive";  

  //=================================== Get versity List =======================

  static String getVersityList({required String query}) => "/university/search?query=$query";   


  //=============================== Exit the user =============================   


  static String exitUser({required String userId}) => "/user/update/$userId"; 

  //================================ Get Sponser ================================   

  static String getSponsor({required String userId}) => "/sponsor/retrive/app-user/$userId"; 
  static String getAdds({required String userId}) => "/sponsor/retrive/ad/app-user/$userId"; 

}