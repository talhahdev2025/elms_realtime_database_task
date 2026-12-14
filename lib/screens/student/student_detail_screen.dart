import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/student/student_repository.dart';

class StudentDetailScreen extends StatelessWidget {
  const StudentDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Student',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('name'),
      FieldDefinition('email', type: TextInputType.emailAddress),
      FieldDefinition('class'),
      FieldDefinition('rollNumber'),
    ],
      onUpdate: (data, id) async {
      return await StudentRepository().updateStudent(data: data, id: id);
    },
  );
}
