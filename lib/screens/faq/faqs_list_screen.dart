import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/no_found_widget.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/faq/faq_data.dart';
import 'package:flutter_24/screens/faq/faq_repository.dart';

class FaqsListScreen extends StatefulWidget {
  const FaqsListScreen({super.key});

  @override
  State<FaqsListScreen> createState() => _FaqsListScreenState();
}

class _FaqsListScreenState extends State<FaqsListScreen> {
  late Future<List<Map<String, String>>> faqsFuture;
  @override
  void initState() {
    faqsFuture = FaqRepository().fetchStaff();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: faqsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return NoFoundWidget(message: 'Error: ${snapshot.error}');
        }
        final faqs = snapshot.data ?? [];
        if (faqs.isEmpty) {
          return const NoFoundWidget(message: 'No FAQs data found');
        }
        // print(faqs);

        return RecordList(
          title: 'FAQs',
          records: faqs,
          primary: 'question',
          secondary: 'answer',
          detailRoute: AppRoutes.faqDetails,
          onDelete: (id) async {
            return await FaqRepository().deleteFaq(id: id);
          },
        );
      },
    );
  }
}
