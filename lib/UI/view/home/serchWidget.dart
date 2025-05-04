// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:arafat/core/reusaple_componant/custom_text_fiked.dart';

class SearchFormField extends StatelessWidget {
  const SearchFormField({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: CustomTextForm1(
        label: "عن ماذا تبحث",
        onTap: () {
          print("tap");
        },
        readOnly: true,
        controller: TextEditingController(),
        suffixIcon: const Icon(Icons.filter_list_outlined),
        icon: const Icon(Icons.search),
      ),
    );
  }
}
