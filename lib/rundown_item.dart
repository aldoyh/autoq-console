import 'package:flutter/material.dart';

class RundownItem {
  final String id;
  final String rundownId;
  final String templateDefinitionId;
  final Map<String, dynamic> data;

  RundownItem({
    required this.id,
    required this.rundownId,
    required this.templateDefinitionId,
    required this.data,
  });
}

class RundownItemProvider with ChangeNotifier {
  final List<RundownItem> _rundownItems = [];

  List<RundownItem> getRundownItemsForRundown(String rundownId) {
    return _rundownItems.where((item) => item.rundownId == rundownId).toList();
  }

  void addRundownItem(RundownItem item) {
    _rundownItems.add(item);
    notifyListeners();
  }
}
