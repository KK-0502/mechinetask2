import 'package:flutter/material.dart';
import 'package:mechinetask1/Api_Services/api_Services.dart';
import 'package:mechinetask1/Model/treatment_Model.dart';

class TreatmentProvider extends ChangeNotifier {
  List<TreatmentModel> treatments = [];
  bool isLoading = false;

  Future<void> fetchTreatments() async {
    isLoading = true;
    notifyListeners();

    treatments =await ApiServices.getTreatments();

    isLoading = false;
    notifyListeners();
  }
}