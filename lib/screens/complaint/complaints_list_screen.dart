import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/common/no_found_widget.dart';
import 'package:flutter_24/screens/complaint/complaint_data.dart';
import 'package:flutter_24/screens/complaint/complaint_repository.dart';

class ComplaintsListScreen extends StatefulWidget {
  const ComplaintsListScreen({super.key});

  @override
  State<ComplaintsListScreen> createState() => _ComplaintsListScreenState();
}

class _ComplaintsListScreenState extends State<ComplaintsListScreen> {
  late Future<List<Map<String, String>>> futureComplaints;

  @override
  void initState() {
    super.initState();
    futureComplaints = ComplaintRepository().fetchComplaints();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: futureComplaints,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return NoFoundWidget(message: 'Error: ${snapshot.error}');
        }
        final complaintsData = snapshot.data ?? [];
        if (complaintsData.isEmpty) {
          return const NoFoundWidget(message: 'No Complaints data found');
        }
        // print(complaintsData);

        return RecordList(
          title: 'Complaints',
          records: complaintsData,
          primary: 'title',
          secondary: 'studentId',
          status: 'status',
          detailRoute: AppRoutes.complaintDetails,
          onDelete: (id) async {
            return await ComplaintRepository().deleteComplaint(id: id);
          },
        );
      },
    );
  }
}
