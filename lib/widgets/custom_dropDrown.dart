import 'package:flutter/material.dart';

class CustomDropDown extends StatelessWidget {
  List<String>? items;
  String? labelText;
  String? Function(String?)? validator;
  Function(String?)? onChanged;
  CustomDropDown({super.key, this.items,this.labelText,this.onChanged,this.validator});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: DropdownButtonFormField(
        validator:validator ,
        decoration: InputDecoration(
          
          labelText: labelText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12)
          )
        ),
          items: items
              ?.map((e) => DropdownMenuItem(
                    child: Text(e),
                    value: e,
                  ))
              .toList(),
          onChanged:onChanged ),
    );
  }
}
