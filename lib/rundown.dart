import 'package:flutter/material.dart';

class Rundown {
  final String id;
  final String projectId;
  String name;

  Rundown({required this.id, required this.projectId, required this.name});
}

class RundownProvider with ChangeNotifier {
  final List<Rundown> _rundowns = [];

  List<Rundown> getRundownsForProject(String projectId) {
    return _rundowns.where((rundown) => rundown.projectId == projectId).toList();
  }

  void addRundown(Rundown rundown) {
    _rundowns.add(rundown);
    notifyListeners();
  }
}
