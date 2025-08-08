import 'dart:convert';

import 'package:mechinetask1/Model/branch_Model.dart';
import 'package:mechinetask1/Model/patient_Model.dart';
import 'package:mechinetask1/Model/treatment_Model.dart';
import 'package:mechinetask1/utils/shared_Prefs.dart';
import 'package:http/http.dart' as http ;

class ApiServices {
  static const baseUrl="https://flutter-amr.noviindus.in/api/";

  static Future<List<PatientModel>>getPatint()async{
    final token = await SharedPrefs.getToken();
    final res = await http.get(Uri.parse("${baseUrl}PatientList"),
    headers: {'Authorization' :'Bearer $token'},
    );
    if (res.statusCode==200) {
      final List<dynamic>jsonData=json.decode(res.body);
      return jsonData.map((e)=>PatientModel.fromJson(e)).toList();
    }else{
      return[];
    }
  }

  static Future<List<TreatmentModel>>getTreatments()async{
    final token = await SharedPrefs.getToken();
    final res = await http.get(Uri.parse("${baseUrl}TreatmentList"),
    headers: {'Authorization' :'Bearer $token'},
    );
   if (res.statusCode == 200) {
    final Map<String, dynamic> responseData = json.decode(res.body);
    if (responseData['status'] == true && responseData['treatments'] is List) {
      final List<dynamic> jsonData = responseData['treatments'];
      return jsonData.map((e) => TreatmentModel.fromJson(e)).toList();
    } else {
      print("Unexpected response: $responseData");
      return [];
    }
  } else {
    print("Failed to fetch branches: ${res.body}");
    return [];
  }
  }

  static Future<List<BranchModel>> getBranches() async {
  final token = await SharedPrefs.getToken();
  final res = await http.get(
    Uri.parse("${baseUrl}BranchList"),
    headers: {'Authorization': 'Bearer $token'},
  );

  if (res.statusCode == 200) {
    final Map<String, dynamic> responseData = json.decode(res.body);
    if (responseData['status'] == true && responseData['branches'] is List) {
      final List<dynamic> jsonData = responseData['branches'];
      return jsonData.map((e) => BranchModel.fromJson(e)).toList();
    } else {
      print("Unexpected response: $responseData");
      return [];
    }
  } else {
    print("Failed to fetch branches: ${res.body}");
    return [];
  }
}


}