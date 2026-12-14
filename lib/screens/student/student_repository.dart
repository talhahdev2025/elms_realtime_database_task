import 'package:flutter_24/screens/common/remote_datasource.dart';
import 'package:flutter_24/screens/student/student_model.dart';

class StudentRepository {
  StudentRepository({RemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? RemoteDatasource();

  final RemoteDatasource _remoteDatasource;

  Future<List<Map<String, String>>> fetchStudent() async {
    final data = await _remoteDatasource.fetch(node: 'students');
    return data.entries.map((e) {
      final student = Map<String, dynamic>.from(e.value as Map);
      return {
        'id': e.key.toString(),
        'name': student['name']?.toString() ?? '',
        'email': student['email']?.toString() ?? '',
        'class': student['class']?.toString() ?? '',
        'rollNumber': student['rollNumber']?.toString() ?? '',
      };
    }).toList();
  }

  Future<void> updateStudent({
    required Map<String, String> data,
    required String id,
  }) async {
    await _remoteDatasource.update(node: 'students', data: data, id: id);
  }

   Future<void> deleteStudent({required String id}) async {
    await _remoteDatasource.delete(node: 'students', id: id);
  }
}
