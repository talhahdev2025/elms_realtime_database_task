import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/no_found_widget.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/student/student_model.dart';
import 'package:flutter_24/screens/student/student_repository.dart';

class StudentsListScreen extends StatefulWidget {
  const StudentsListScreen({super.key});

  @override
  State<StudentsListScreen> createState() => _StudentsListScreenState();
}

class _StudentsListScreenState extends State<StudentsListScreen> {
  late Future<List<Map<String, String>>> studentFuture;
  @override
  void initState() {
    studentFuture = StudentRepository().fetchStudent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, String>>>(
      future: studentFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return NoFoundWidget(message: 'Error: ${snapshot.error}');
        }
        final students = snapshot.data ?? [];
        if (students.isEmpty) {
          return const NoFoundWidget(message: 'No Student data found');
        }
        return RecordList(
          title: 'Students',
          records: students,
          primary: 'name',
          secondary: 'rollNumber',
          detailRoute: AppRoutes.studentDetails,
          onDelete: (id) async {
            return await StudentRepository().deleteStudent(id: id);
          },
        );
      },
    );
  }
}
