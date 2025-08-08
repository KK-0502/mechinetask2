import 'package:flutter/material.dart';
import 'package:mechinetask1/Api_Services/api_Services.dart';
import 'package:mechinetask1/Model/branch_Model.dart';

class BranchProvider extends ChangeNotifier {
  List<BranchModel> branches = [];
  bool isLoading = false;

  Future<void> fetchBranches() async {
    isLoading = true;
    notifyListeners();

    branches=await ApiServices.getBranches();

    isLoading = false;
    notifyListeners();
  }
}
