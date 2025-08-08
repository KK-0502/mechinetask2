import 'package:flutter/material.dart';
import 'package:mechinetask1/Model/treatment_Model.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Treatments/Components/maleAndFemale.dart';
import 'package:mechinetask1/View_Model/Treatment_Provider/treatment_Provider.dart';
import 'package:provider/provider.dart';

class TypeTreatment extends StatefulWidget {
  const TypeTreatment({super.key});

  @override
  State<TypeTreatment> createState() => _TypeTreatmentState();
}

class _TypeTreatmentState extends State<TypeTreatment> {
  TreatmentModel? selectedTreatment;

  final TextEditingController treatmentController = TextEditingController();
  final TextEditingController maleController = TextEditingController();
  final TextEditingController femaleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Fetch treatments only once
    Future.microtask(() {
      Provider.of<TreatmentProvider>(context, listen: false).fetchTreatments();
    });
  }

  @override
  void dispose() {
    treatmentController.dispose();
    maleController.dispose();
    femaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final treatmentProvider = Provider.of<TreatmentProvider>(context);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Select Treatment",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            treatmentProvider.isLoading
                ? const CircularProgressIndicator()
                : Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(169, 231, 230, 230),
                      borderRadius: BorderRadius.circular(8.53),
                    ),
                    child: DropdownButtonFormField<TreatmentModel>(
                      value: selectedTreatment,
                      isExpanded: true,
                      hint: const Text("Select a treatment"),
                      icon: const Icon(
                        Icons.keyboard_arrow_down_outlined,
                        color: Color(0XFF006837),
                      ),
                      items: treatmentProvider.treatments
                          .map(
                            (treatment) => DropdownMenuItem(
                              value: treatment,
                              child: Text(
                                treatment.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedTreatment = value;
                          treatmentController.text = value?.name ?? "";
                        });
                      },
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                    ),
                  ),
            const SizedBox(height: 20),

            Maleandfemale(
              maleController: maleController,
              femaleController: femaleController,
            ),
          ],
        ),
      ),
    );
  }
}
