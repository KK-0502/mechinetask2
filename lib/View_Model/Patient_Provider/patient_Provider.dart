import 'package:flutter/material.dart';
import 'package:mechinetask1/Api_Services/api_Services.dart';
import 'package:mechinetask1/Model/patient_Model.dart';

class PatientProvider extends ChangeNotifier {
  List<PatientModel> patients = [];
  bool isLoading = false;
  Future<void> loadPatients() async {
    isLoading = true;
    notifyListeners();

    patients = await ApiServices.getPatint();

    isLoading = false;
    notifyListeners();
  }
}
