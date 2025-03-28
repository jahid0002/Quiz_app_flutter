import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../custom_text/custom_text.dart';

class CustomPopupmenuButton extends StatelessWidget {
  const CustomPopupmenuButton({
    super.key,
    required this.onChanged,
    this.icons,
    required this.items,
  });

  final List<String> items;
  final ValueChanged<String> onChanged;
  final IconData? icons;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      color: AppColors.white,
      icon: Icon(
        icons ?? Icons.arrow_drop_down,
        color: AppColors.brinkPink,
      ),
      itemBuilder: (context) => List.generate(items.length, (index) {
        return PopupMenuItem(
          onTap: () => onChanged(items[index]),
          child: CustomText(
            textAlign: TextAlign.center,
            text: items[index],
            color: AppColors.black,
            fontSize: 14.w,
            fontWeight: FontWeight.w300,
          ),
        );
      }),
    );
  }
}


class CustomPopupmenuButton2 extends StatelessWidget {
  const CustomPopupmenuButton2({
    super.key,
    required this.onChanged,
    this.icons,
    required this.items,
  }); 

  final List<Country> items;
  final ValueChanged<Country> onChanged;
  final IconData? icons;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      color: AppColors.white,
      icon: Icon(
        icons ?? Icons.arrow_drop_down,
        color: AppColors.primary,
      ),
      itemBuilder: (context) => List.generate(items.length, (index) {
        return PopupMenuItem(
          onTap: () => onChanged(items[index]),
          child: CustomText(
            textAlign: TextAlign.center,
            text: items[index].common??'',
            color: AppColors.primary,
            fontSize: 14.w,
            fontWeight: FontWeight.w300,
          ),
        );
      }),
    );
  }
}
 

 class Country {
  String? common;
  String? shortName;
  String? flagUrl;

  Country({
    this.common,
    this.shortName,
    this.flagUrl,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
    common: json["common"],
    shortName: json["shortName"],
    flagUrl: json["flagUrl"],
  );

  Map<String, dynamic> toJson() => {
    "common": common,
    "shortName": shortName,
    "flagUrl": flagUrl,
  };
}