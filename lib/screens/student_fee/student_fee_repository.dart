import 'package:flutter_24/screens/common/remote_datasource.dart';
import 'package:flutter_24/screens/student/student_model.dart';

class StudentFeeRepository {
  StudentFeeRepository({RemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? RemoteDatasource();

  final RemoteDatasource _remoteDatasource;

  Future<List<Map<String, String>>> fetchStudentFee() async {
    final data = await _remoteDatasource.fetch(node: 'studentFees');
    return data.entries.map((e) {
      final student = Map<String, dynamic>.from(e.value as Map);
      return {
        'id': e.key.toString(),
        'amount': student['amount']?.toString() ?? '',
        'month': student['month']?.toString() ?? '',
        'status': student['status']?.toString() ?? '',
        'studentId': student['studentId']?.toString() ?? '',
      };
    }).toList();
  }


  Future<void> updateStudentFee({
    required Map<String, String> data,
    required String id,
  }) async {
    await _remoteDatasource.update(node: 'studentFees', data: data, id: id);
  }


   Future<void> deleteStudentFee({required String id}) async {
    await _remoteDatasource.delete(node: 'studentFees', id: id);
  }
}
