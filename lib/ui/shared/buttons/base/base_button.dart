import 'package:flutter/material.dart';

class BaseButton extends StatelessWidget {
  final String text;
  final bool hasLoading;

  const BaseButton({
    super.key,
    required this.text,
    this.hasLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      child: hasLoading
          ? CircularProgressIndicator()
          : Row(
              children: [Text(text)],
            ),
      onPressed: hasLoading ? null : () {},
    );
  }
}
