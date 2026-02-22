import 'package:flutter/foundation.dart';
import '../models/team.dart';

class TeamProvider extends ChangeNotifier {
  final List<Team> _teams = [];

  List<Team> get teams => _teams;

  Team? getTeamById(String id) {
    try {
      return _teams.firstWhere((team) => team.id == id);
    } catch (e) {
      return null;
    }
  }

  void addTeam(Team team) {
    _teams.add(team);
    notifyListeners();
  }

  void updateTeam(Team team) {
    final index = _teams.indexWhere((t) => t.id == team.id);
    if (index != -1) {
      _teams[index] = team;
      notifyListeners();
    }
  }

  void deleteTeam(String id) {
    _teams.removeWhere((team) => team.id == id);
    notifyListeners();
  }
}
