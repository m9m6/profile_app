import 'package:flutter/material.dart';
import '../model/text_form_field_model.dart';
import '../styles/app_styles.dart';

class CustomTextFormField extends StatelessWidget {
  final TextFormFieldModel itemTFFM;

  const CustomTextFormField({super.key, required this.itemTFFM});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if ((itemTFFM.heading ?? '').trim().isNotEmpty)
          Text(
            itemTFFM.heading!,
            style: AppStyles.itemsText.copyWith(
              color: Colors.grey,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
        SizedBox(
          width: 260,
          height: 36,
          child: TextFormField(
            decoration: InputDecoration(
              fillColor: Colors.transparent,
              filled: true,
              suffixIcon: itemTFFM.isIcon
                  ? Icon(
                itemTFFM.suffixIcon ?? Icons.arrow_drop_down,
                color: Colors.black,
              )
                  : null,
              hintText: itemTFFM.hintText,
              hintStyle: AppStyles.itemsText.copyWith(fontSize: 12),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(width: 1, color: Colors.black),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}
