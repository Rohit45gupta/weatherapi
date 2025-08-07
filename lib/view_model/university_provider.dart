import 'package:flutter/cupertino.dart';

import '../model/university_model.dart';
import '../services/university_service.dart';

class UniversityProvider with ChangeNotifier{
  List<UniversityModel> _universities = [];
  bool _isLoading = false;

  List<UniversityModel> get universities => _universities;
  bool get isLoading => _isLoading;

  Future<void> fetchUniversities() async {
    _isLoading = true;
    notifyListeners();

    try{
      final universities = await UniversityApiService.fetchUniversities();
      _universities = universities;
      notifyListeners();
    }catch(e){
    throw Exception('Failed to load universities');
    }
    _isLoading = false;
    notifyListeners();

  }
}