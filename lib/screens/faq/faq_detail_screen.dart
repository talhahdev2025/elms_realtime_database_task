import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';

class FaqDetailScreen extends StatelessWidget {
  const FaqDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'FAQ',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('question', lines: 2),
      FieldDefinition('answer', lines: 5),
    ],
  );
}
