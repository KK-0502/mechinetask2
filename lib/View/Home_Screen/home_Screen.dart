import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Home_List/home_List.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Home_Top_Pos/home_Search_Bar.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Home_Top_Pos/home_Sort.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Home_Top_Pos/home_Top_Bar.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Register_Button/register_Button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HomeTopBar(),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: HomeSearchBar(),
              ),
              HomeSort(),
              Divider(),
              SizedBox(
                height: (MediaQuery.of(context).size.height * 0.6),
                child: HomeList(),
              ),
              RegisterButton(),
            ],
          ),
        ),
      ),
    );
  }
}
