import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mechinetask1/utils/shared_Prefs.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;

  final baseUri = "https://flutter-amr.noviindus.in/api/Login";
  Future<bool> login(String username, String password) async {
    //Track loading status (used to disable button while login is in progress)
    isLoading = true;
    notifyListeners();
    try {
      var url = Uri.parse(baseUri);
      // Make the POST request
      var response = await http.post(
        url,
        body: {'username': username, 'password': password},
      );
      isLoading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        // Save token using SharedPreferences helper
        await SharedPrefs.saveTocken(data['token']);
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e.toString());
      return false;
    }
  }
}
