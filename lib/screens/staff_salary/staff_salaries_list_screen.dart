import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/staff_salary/staff_salary_data.dart';
import 'package:flutter_24/screens/staff_salary/staff_salary_repository.dart';

class StaffSalariesListScreen extends StatefulWidget {
  const StaffSalariesListScreen({super.key});

  @override
  State<StaffSalariesListScreen> createState() =>
      _StaffSalariesListScreenState();
}

class _StaffSalariesListScreenState extends State<StaffSalariesListScreen> {
  late Future<List<Map<String, String>>> staffSalaryFuture;
  @override
  void initState() {
    super.initState();
    staffSalaryFuture = StaffSalaryRepository().fetchStaffStudent();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: staffSalaryFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final staffSalariesData = snapshot.data ?? [];
        if (staffSalariesData.isEmpty) {
          return const Center(child: Text('No Staff Salary Data found'));
        }
        return RecordList(
          title: 'Staff Salaries',
          records: staffSalariesData,
          primary: 'staffId',
          secondary: 'month',
          status: 'status',
          detailRoute: AppRoutes.staffSalaryDetails,
        );
      },
    );
  }
}
