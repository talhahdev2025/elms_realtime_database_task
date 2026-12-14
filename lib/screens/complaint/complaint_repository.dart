import 'package:flutter/widgets.dart';
import 'package:flutter_24/screens/common/remote_datasource.dart';
import 'package:flutter_24/screens/student/student_model.dart';

class ComplaintRepository {
  ComplaintRepository({RemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? RemoteDatasource();

  final RemoteDatasource _remoteDatasource;

  Future<List<Map<String, String>>> fetchComplaints() async {
    final data = await _remoteDatasource.fetch(node: 'complaints');
    return data.entries.map((e) {
      final staff = Map<String, dynamic>.from(e.value as Map);
      return {
        'id': e.key.toString(),
        'date': staff['date']?.toString() ?? '',
        'description': staff['description']?.toString() ?? '',
        'status': staff['status']?.toString() ?? '',
        'studentId': staff['studentId']?.toString() ?? '',
        'title': staff['title']?.toString() ?? '',
      };
    }).toList();
  }

  Future<void> updateComplaint({
    required Map<String, String> complaint,
    required String id,
  }) async {
    await _remoteDatasource.update(node: 'complaints', id: id, data: complaint);
  }

  Future<void> deleteComplaint({required String id}) async {
    await _remoteDatasource.delete(node: 'complaints', id: id);
  }
}
