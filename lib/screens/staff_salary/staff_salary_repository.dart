import 'package:flutter_24/screens/common/remote_datasource.dart';
import 'package:flutter_24/screens/student/student_model.dart';

class StaffSalaryRepository {
  StaffSalaryRepository({RemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? RemoteDatasource();

  final RemoteDatasource _remoteDatasource;

  Future<List<Map<String,String>>> fetchStaffStudent() async {
    final data = await _remoteDatasource.fetch(node: 'staffSalaries');
    return data.entries.map((e) {
      final student = Map<String, dynamic>.from(e.value as Map);
      return {
        'id': e.key.toString(),
        'amount': student['amount']?.toString() ?? '',
        'month': student['month']?.toString() ?? '',
        'staffId': student['staffId']?.toString() ?? '',
        'status': student['status']?.toString() ?? '',
      };
    }).toList();
  }
  Future<void> updateStaff({
    required Map<String, String> data,
    required String id,
  }) async {
    await _remoteDatasource.update(node: 'staffSalaries', data: data, id: id);
  }

   Future<void> deleteStaffSalary({required String id}) async {
    await _remoteDatasource.delete(node: 'staffSalaries', id: id);
  }
}
