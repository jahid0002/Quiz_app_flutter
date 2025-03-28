
// Country countryFromJson(String str) => Country.fromJson(json.decode(str));

// String countryToJson(Country data) => json.encode(data.toJson());

// class Country {
//   String? common;
//   String? shortName;
//   String? flagUrl;

//   Country({
//     this.common,
//     this.shortName,
//     this.flagUrl,
//   });

//   factory Country.fromJson(Map<String, dynamic> json) => Country(
//         common: json["common"],
//         shortName: json["shortName"],
//         flagUrl: json["flagUrl"],
//       );

//   Map<String, dynamic> toJson() => {
//         "common": common,
//         "shortName": shortName,
//         "flagUrl": flagUrl,
//       };
// }