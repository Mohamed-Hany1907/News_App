import 'package:flutter/material.dart';
import 'package:masr_news/model/SourceResponse.dart';

import '../../../utils/styles.dart';

class SourceNameWidget extends StatelessWidget {
  SourceNameWidget({required this.source, required this.isSelected});
  Source source;
  bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Text(
      source.name ?? '',
      style:
          isSelected
              ? Theme.of(context).textTheme.headlineLarge
              : Theme.of(context).textTheme.headlineMedium,
    );
  }
}
