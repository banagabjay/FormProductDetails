import 'package:flutter/material.dart';

class ResultDialog extends StatelessWidget {
  final Object data;

  const ResultDialog({super.key, required this.data});

  static void show(BuildContext context, Object data) {
    showDialog(
      context: context,
      builder: (context) => ResultDialog(data: data),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> dataMap;
    if (data is Map<String, dynamic>) {
      dataMap = data as Map<String, dynamic>;
    } else {
      dataMap = (data as dynamic).toJson();
    }

    return AlertDialog(
      title: const Text('Registration Summary'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: dataMap.entries
            .map((entry) => Text('${entry.key}: ${entry.value}'))
            .toList(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
