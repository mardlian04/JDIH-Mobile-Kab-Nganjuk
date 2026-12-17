import 'package:flutter/material.dart';
import 'jenis_item_widget.dart';

class JenisListWidget extends StatelessWidget {
  final List<String> jenisList;

  const JenisListWidget({super.key, required this.jenisList});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
            (context, index) {
          return JenisItemWidget(jenis: jenisList[index]);
        },
        childCount: jenisList.length,
      ),
    );
  }
}