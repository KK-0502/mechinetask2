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
    final res = await http.get(Uri.parse("${baseUrl}BranchList"),
    headers: {'Authorization' :'Bearer $token'},
    );
   if (res.statusCode==200) {
      final List<dynamic>jsonData=json.decode(res.body);
      return jsonData.map((e)=>TreatmentModel.fromJson(e)).toList();
    }else{
      return[];
    }
  }

  static Future<List<BranchModel>>getBranches()async{
    final token = await SharedPrefs.getToken();
    final res = await http.get(Uri.parse("${baseUrl}BranchList"),
    headers: {'Authorization' :'Bearer $token'},
    );
   if (res.statusCode==200) {
      final List<dynamic>jsonData=json.decode(res.body);
      return jsonData.map((e)=>BranchModel.fromJson(e)).toList();
    }else{
      return[];
    }
  }  
}