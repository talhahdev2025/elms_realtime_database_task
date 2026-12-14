import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/no_found_widget.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/student_fee/student_fee_repository.dart';

class StudentFeesListScreen extends StatefulWidget {
  const StudentFeesListScreen({super.key});

  @override
  State<StudentFeesListScreen> createState() => _StudentFeesListScreenState();
}

class _StudentFeesListScreenState extends State<StudentFeesListScreen> {
  late Future<List<Map<String, String>>> futureStudentFees;

  @override
  void initState() {
    super.initState();
    futureStudentFees = StudentFeeRepository().fetchStudentFee();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: futureStudentFees,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      }
      if (snapshot.hasError) {
        return NoFoundWidget(message: 'Error: ${snapshot.error}');
      }
      final studentFeeData = snapshot.data ?? [];
      if (studentFeeData.isEmpty) {
        return const NoFoundWidget(message: 'No Student Fee data found');
      }
      return RecordList(
        title: 'Student Fees',
        records: studentFeeData,
        primary: 'studentId',
        secondary: 'month',
        status: 'status',
        detailRoute: AppRoutes.studentFeeDetails,
        onDelete: (id) async {
          return await StudentFeeRepository().deleteStudentFee(id: id);
        },
      );
    },
  );
}
