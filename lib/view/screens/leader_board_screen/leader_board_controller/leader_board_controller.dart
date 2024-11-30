import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/leaderbrod_model/leaderbord_model.dart';
import 'package:get/get.dart';

class LeaderBoardController extends GetxController {
  //==================== Leader Broad Tab ====================
  RxList<String> tabNamelist =
      <String>[AppStrings.weekly, AppStrings.monthly].obs;

  RxInt currentIndex = 0.obs;

  Rx<Status> rxRequestStatus = Status.loading.obs;
  RxList<LeaderbordModel> leaderBoardModelList = <LeaderbordModel>[].obs; 
 

  //============================== Get Leader Board Data ============================== 



  Future<void> getLeaderBoardData() async { 
    leaderBoardModelList.value = [];
    String period = currentIndex.value == 0
        ? AppStrings.weeklySmall
        : AppStrings.monthlySamll;

    var response =
        await ApiClient.getData(ApiUrl.getLeaderboard(period: period));

    if (response.statusCode == 200) {
      rxRequestStatus.value = Status.completed;
      var data = response.body["data"];
      leaderBoardModelList.value = List<LeaderbordModel>.from(
          data.map((x) => LeaderbordModel.fromJson(x)));
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        rxRequestStatus.value = Status.internetError;
      } else {
        rxRequestStatus.value = Status.error;
      }
      ApiChecker.checkApi(response);
      refresh();
    }
  } 

  @override
  void onInit() {
    getLeaderBoardData();
    super.onInit();
  }
}
