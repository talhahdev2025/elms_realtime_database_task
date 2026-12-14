import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/staff/staff_repository.dart';

class StaffDetailScreen extends StatelessWidget {
  const StaffDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Staff',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('name'),
      FieldDefinition('email', type: TextInputType.emailAddress),
      FieldDefinition('role'),
      FieldDefinition('department'),
    ],
    onUpdate: (data, id) async {
      return await StaffRepository().updateStaff(data: data, id: id);
    },
  );
}
