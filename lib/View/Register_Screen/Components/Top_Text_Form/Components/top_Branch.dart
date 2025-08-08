import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';
import 'package:mechinetask1/Model/branch_Model.dart';
import 'package:mechinetask1/View_Model/Branch_Provider/branch_Provider.dart';
import 'package:provider/provider.dart';

class TopBranch extends StatefulWidget {
  final Function(BranchModel)? onSelected;
  final TextEditingController branchController;

  const TopBranch({
    super.key,
    this.onSelected,
    required this.branchController,
  });

  @override
  State<TopBranch> createState() => _TopBranchState();
}

class _TopBranchState extends State<TopBranch> {
  BranchModel? selectedBranch;

  @override
  void initState() {
    super.initState();
    final branchProvider =
        Provider.of<BranchProvider>(context, listen: false);
    branchProvider.fetchBranches();
  }

  @override
  Widget build(BuildContext context) {
    final branchProvider = Provider.of<BranchProvider>(context);
    TestDecoration textStyle = TestDecoration();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Branch", style: textStyle.loginTextFormStyle),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: const Color.fromARGB(169, 231, 230, 230),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: DropdownButtonFormField<BranchModel>(
            value: selectedBranch,
            isExpanded: true,
            hint: const Text("Select the branch"),
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Color(0XFF006837),
            ),
            items: branchProvider.branches
                .map((branch) => DropdownMenuItem(
                      value: branch,
                      child: Text(branch.name),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() {
                selectedBranch = value;
              });

              if (value != null) {
                widget.branchController.text = value.name; 

                if (widget.onSelected != null) {
                  widget.onSelected!(value);
                }
              }
            },
            decoration: const InputDecoration(
              border: InputBorder.none,
            ),
            validator: (value) =>
                value == null ? 'Please select a branch' : null,
          ),
        ),
      ],
    );
  }
}
