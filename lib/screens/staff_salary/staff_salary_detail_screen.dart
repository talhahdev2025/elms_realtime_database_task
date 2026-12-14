import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/staff_salary/staff_salary_repository.dart';

class StaffSalaryDetailScreen extends StatelessWidget {
  const StaffSalaryDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Staff Salary',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('staffId'),
      FieldDefinition('month'),
      FieldDefinition('amount', type: TextInputType.number),
      FieldDefinition('status', options: ['paid', 'pending']),
    ],
    onUpdate: (data, id) async {
      return await StaffSalaryRepository().updateStaff(data: data, id: id);
    },
  );
}
