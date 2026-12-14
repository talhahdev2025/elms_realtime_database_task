import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/complaint/complaint_repository.dart';

class ComplaintDetailScreen extends StatelessWidget {
  const ComplaintDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Complaint',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('studentId'),
      FieldDefinition('title'),
      FieldDefinition('description', lines: 4),
      FieldDefinition('status', options: ['pending', 'resolved']),
      FieldDefinition('date', isDate: true),
    ],
    onUpdate: (data, id) async {
      return await ComplaintRepository().updateComplaint(
        complaint: data,
        id: id,
      );
    },
  );
}
