import 'package:http/http.dart' as http;

import '../model/university_model.dart';

class UniversityApiService{
  static Future<List<UniversityModel>> fetchUniversities() async{
    const url = 'http://universities.hipolabs.com/search?country=United+States';
     final response = await http.get(Uri.parse(url));
     if(response.statusCode == 200){
       return universityModelFromJson(response.body);

     }else{
       throw Exception('Failed to load universities');
     }
  }
}


