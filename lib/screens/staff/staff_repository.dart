import 'package:flutter_24/screens/common/remote_datasource.dart';
import 'package:flutter_24/screens/student/student_model.dart';

class StaffRepository {
  StaffRepository({RemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? RemoteDatasource();

  final RemoteDatasource _remoteDatasource;

  Future<List<Map<String, String>>> fetchStaff() async {
    final data = await _remoteDatasource.fetch(node: 'staff');
    return data.entries.map((e) {
      final staff = Map<String, dynamic>.from(e.value as Map);
      return {
        'id': e.key.toString(),
        'name': staff['name']?.toString() ?? '',
        'email': staff['email']?.toString() ?? '',
        'role': staff['role']?.toString() ?? '',
        'department': staff['department']?.toString() ?? '',
      };
    }).toList();
  }

  Future<void> updateStaff({
    required Map<String, String> data,
    required String id,
  }) async {
    await _remoteDatasource.update(node: 'staff', data: data, id: id);
  }

   Future<void> deleteStaff({required String id}) async {
    await _remoteDatasource.delete(node: 'staff', id: id);
  }
}
