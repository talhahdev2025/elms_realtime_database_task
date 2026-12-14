import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/student_fee/student_fee_repository.dart';

class StudentFeeDetailScreen extends StatelessWidget {
  const StudentFeeDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;

  @override
  Widget build(BuildContext context) {
    return RecordForm(
      module: 'Student Fee',
      record: record,
      isEditing: isEditing,
      fields: const [
        FieldDefinition('studentId'),
        FieldDefinition('month'),
        FieldDefinition('amount', type: TextInputType.number),
        FieldDefinition('status', options: ['paid', 'pending']),
      ],
      onUpdate: (data, id) async {
        return await StudentFeeRepository().updateStudentFee(
          data: data,
          id: id,
        );
      },
    );
  }
}
