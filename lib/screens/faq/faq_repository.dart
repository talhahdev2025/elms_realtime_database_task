import 'package:flutter_24/screens/common/remote_datasource.dart';
import 'package:flutter_24/screens/student/student_model.dart';

class FaqRepository {
  FaqRepository({RemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? RemoteDatasource();

  final RemoteDatasource _remoteDatasource;

  Future<List<Map<String, String>>> fetchStaff() async {
    final data = await _remoteDatasource.fetch(node: 'faq');
    return data.entries.map((e) {
      final staff = Map<String, dynamic>.from(e.value as Map);
      return {
        'id': e.key.toString(),
        'question': staff['question']?.toString() ?? '',
        'answer': staff['answer']?.toString() ?? '',
      };
    }).toList();
  }

  Future<void> updateFaq({
    required Map<String, String> data,
    required String id,
  }) async {
    return await _remoteDatasource.update(node: 'faq', data: data, id: id);
  }

   Future<void> deleteFaq({required String id}) async {
    await _remoteDatasource.delete(node: 'faq', id: id);
  }
}
