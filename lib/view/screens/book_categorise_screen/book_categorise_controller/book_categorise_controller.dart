// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/cetagories_model/cetagories_model.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/inner_widget/book_categorise_popup.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/inner_widget/pdf_screen/pdf_screen.dart';
import 'package:get/get.dart';
class BookCategoriseController extends GetxController {
  RxBool firstValue = false.obs;

  ///============ Show Family Dailog PopUp===============================
  showPopup( {required CetagoriesModel model}) {
    return showDialog(
        context: Get.context!,
        builder: (_) => AlertDialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
          content: BookCategorisePopup(cetagoriesModel: model, 

          ),
        ));
  } 

  
  //======================== Get All Book Categorise ===========================   

  RxList<CetagoriesModel> cetagoriesModelList = <CetagoriesModel>[].obs;      

  Rx<Status> status = Status.loading.obs;    

  getAllCetagories() async {
   
    var response = await ApiClient.getData(ApiUrl.getCetagories);
    if (response.statusCode == 200) {
      try {
        status.value = Status.completed;
        var data = response.body["data"];
        cetagoriesModelList.value = data.map<CetagoriesModel>((e) => CetagoriesModel.fromJson(e)).toList();
      } catch (e) {
        // Catch parsing issues
        status.value = Status.error;
        debugPrint("Parsing error: $e");
      }
    } else {
      if (response.statusText == ApiClient.somethingWentWrong) {
        status.value = Status.internetError;
      } else {
        status.value = Status.error;
      }
      ApiChecker.checkApi(response);
    }
  } 
//==================================== Search Condition ================================    

searchConditionPdf( {required String condition})async{  

  debugPrint("condition ===========>>>>>>>>>>>>$condition");

  
  for(int i=0;i<cetagoriesModelList.length;i++){

    if(cetagoriesModelList[i].condition1?.name==condition){ 
        Get.to(()=> PdfScreen(pdfUrl: cetagoriesModelList[i].condition1?.pdf ?? "",title: condition)); 
      //  return;
    } else if(cetagoriesModelList[i].condition2?.name==condition){
        Get.to(()=> PdfScreen(pdfUrl: cetagoriesModelList[i].condition2?.pdf ?? "", title: condition,)); 
       // return;
    } else if(cetagoriesModelList[i].condition3?.name==condition){
        Get.to(()=> PdfScreen(pdfUrl: cetagoriesModelList[i].condition3?.pdf ?? "", title: condition,)); 
       // return;
    }else{
    //  continue;
    }


}
}






@override
  void onInit() {
    getAllCetagories();
    super.onInit();
  }



}