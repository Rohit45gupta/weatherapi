// To parse this JSON data, do
//
//     final universityModel = universityModelFromJson(jsonString);

import 'dart:convert';

List<UniversityModel> universityModelFromJson(String str) =>
    List<UniversityModel>.from(
      json.decode(str).map((x) => UniversityModel.fromJson(x)),
    );

String universityModelToJson(List<UniversityModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UniversityModel {
  List<String>? webPages;
  String? stateProvince;
  List<String>? domains;
  AlphaTwoCode? alphaTwoCode;
  Country? country;
  String? name;

  UniversityModel({
    this.webPages,
    this.stateProvince,
    this.domains,
    this.alphaTwoCode,
    this.country,
    this.name,
  });

  factory UniversityModel.fromJson(Map<String, dynamic> json) =>
      UniversityModel(
        webPages:
            json["web_pages"] == null
                ? []
                : List<String>.from(json["web_pages"]!.map((x) => x)),
        stateProvince: json["state-province"],
        domains:
            json["domains"] == null
                ? []
                : List<String>.from(json["domains"]!.map((x) => x)),
        alphaTwoCode: alphaTwoCodeValues.map[json["alpha_two_code"]]!,
        country: countryValues.map[json["country"]]!,
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
    "web_pages":
        webPages == null ? [] : List<dynamic>.from(webPages!.map((x) => x)),
    "state-province": stateProvince,
    "domains":
        domains == null ? [] : List<dynamic>.from(domains!.map((x) => x)),
    "alpha_two_code": alphaTwoCodeValues.reverse[alphaTwoCode],
    "country": countryValues.reverse[country],
    "name": name,
  };
}

enum AlphaTwoCode { US }

final alphaTwoCodeValues = EnumValues({"US": AlphaTwoCode.US});

enum Country { UNITED_STATES }

final countryValues = EnumValues({"United States": Country.UNITED_STATES});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
