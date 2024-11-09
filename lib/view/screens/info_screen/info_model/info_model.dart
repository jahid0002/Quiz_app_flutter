import '../../../../../utils/app_strings/app_strings.dart';

class InfoModel {
  String headerName;
  String secondName;
  String endName;
  String title;

  InfoModel({
    required this.headerName,
    required this.secondName,
    required this.endName,
    required this.title,
  });
}

List<InfoModel> contents = [
  InfoModel(
    headerName: AppStrings.headerName1,
    secondName: AppStrings.secondName1,
    endName: AppStrings.endName1,
    title: AppStrings.title1,
  ),
  InfoModel(
    headerName: AppStrings.headerName2,
    secondName: AppStrings.secondName2,
    endName: AppStrings.endName2,
    title: AppStrings.title1,
  ),
  InfoModel(
    headerName: AppStrings.headerName3,
    secondName: AppStrings.secondName3,
    endName: AppStrings.endName3,
    title: AppStrings.title1,
  ),
  InfoModel(
    headerName: AppStrings.headerName4,
    secondName: AppStrings.secondName4,
    endName: AppStrings.endName4,
    title: AppStrings.title1,
  ),
  InfoModel(
    headerName: AppStrings.headerName5,
    secondName: AppStrings.secondName5,
    endName: AppStrings.endName5,
    title: AppStrings.title1,
  ),
];
