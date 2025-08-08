import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mechinetask1/utils/shared_Prefs.dart';

class RegisterProvider extends ChangeNotifier {
  bool isRegistered = false;

  final String baseUrl = "https://flutter-amr.noviindus.in/api/PatientUpdate";

  Future<bool> registerUser({
  required String name,
  required String executive,
  required String payment,
  required String phone,
  required String address,
  required double totalAmount,
  required double discountAmount,
  required double advanceAmount,
  required double balanceAmount,
  required String dateAndTime,
  required String id,
  required List<String> maleTreatmentIds,
  required List<String> femaleTreatmentIds,
  required String branch,
  required List<String> allTreatments,
}) async {
  try {
    final token = await SharedPrefs.getToken();
    final body = {
      "name": name,
      "executive": executive,
      "payment": payment,
      "phone": phone,
      "address": address,
      "total_amount": totalAmount.toString(),
      "discount_amount": discountAmount.toString(),
      "advance_amount": advanceAmount.toString(),
      "balance_amount": balanceAmount.toString(),
      "date_nd_time": dateAndTime,
      "id": id,
      "male": maleTreatmentIds.join(","),
      "female": femaleTreatmentIds.join(","),
      "branch": branch,
      "treatments": allTreatments.join(","),
    };

    print("Request Body: $body");

    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(body),
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["status"] == true) {
      isRegistered = true;
      notifyListeners();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print("Register Exception: $e");
    return false;
  }
}

}
