import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/no_found_widget.dart';
import 'package:flutter_24/screens/common/remote_datasource.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/staff/staff_data.dart';
import 'package:flutter_24/screens/staff/staff_repository.dart';

class StaffListScreen extends StatefulWidget {
  const StaffListScreen({super.key});

  @override
  State<StaffListScreen> createState() => _StaffListScreenState();
}

class _StaffListScreenState extends State<StaffListScreen> {
  late Future<List<Map<String, String>>> staffFuture;
  @override
  void initState() {
    staffFuture = StaffRepository().fetchStaff();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, String>>>(
      future: staffFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return NoFoundWidget(message: 'Error: ${snapshot.error}');
        }
        final staffs = snapshot.data ?? [];
        if (staffs.isEmpty) {
          return const NoFoundWidget(message: 'No staff data found');
        }
        // print(staffs);
        return RecordList(
          title: 'Staff',
          records: staffs,
          primary: 'name',
          secondary: 'role',
          detailRoute: AppRoutes.staffDetails,
          onDelete: (id) async {
            return await StaffRepository().deleteStaff(id: id);
          },
        );
      },
    );
  }
}
