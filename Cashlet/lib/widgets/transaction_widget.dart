import 'package:first_app/data/constants.dart';
import 'package:flutter/material.dart';

class TransactionWidget extends StatelessWidget {
  const TransactionWidget({super.key, required this.name});

  final String name;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                style: KTextStyle.titleTextStyle,
              ),
              SizedBox(height: 10),
              Text(
                'This is a simple transaction widget.',
                style: KTextStyle.descriptionTextStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}