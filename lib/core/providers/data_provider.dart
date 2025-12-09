import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/child.dart';
import '../../models/task.dart';
import '../../models/reward.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError());

final childrenProvider = StateNotifierProvider<ChildrenNotifier, List<Child>>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ChildrenNotifier(prefs);
});

class ChildrenNotifier extends StateNotifier<List<Child>> {
  final SharedPreferences _prefs;
  static const _key = 'children';

  ChildrenNotifier(this._prefs) : super([]) {
    _load();
  }

  void _load() {
    final jsonString = _prefs.getString(_key);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      state = jsonList.map((e) => Child.fromJson(e)).toList();
    }
  }

  Future<void> _save() async {
    final jsonList = state.map((e) => e.toJson()).toList();
    await _prefs.setString(_key, jsonEncode(jsonList));
  }

  Future<void> addChild(Child child) async {
    state = [...state, child];
    await _save();
  }
  
  Future<void> updateChild(Child child) async {
    state = [
      for (final c in state)
        if (c.id == child.id) child else c
    ];
    await _save();
  }

  Future<void> addPoints(String childId, int points) async {
    state = [
      for (final c in state)
        if (c.id == childId) c.copyWith(points: c.points + points) else c
    ];
    await _save();
  }

  Future<void> deductPoints(String childId, int points) async {
    state = [
      for (final c in state)
        if (c.id == childId) c.copyWith(points: c.points - points) else c
    ];
    await _save();
  }
}

final tasksProvider = StateNotifierProvider<TasksNotifier, List<Task>>((ref) {
    final prefs = ref.watch(sharedPreferencesProvider);
    return TasksNotifier(prefs);
});

class TasksNotifier extends StateNotifier<List<Task>> {
  final SharedPreferences _prefs;
  static const _key = 'tasks';

  TasksNotifier(this._prefs) : super([]) {
    _load();
  }

  void _load() {
    final jsonString = _prefs.getString(_key);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      state = jsonList.map((e) => Task.fromJson(e)).toList();
    }
  }

  Future<void> _save() async {
    final jsonList = state.map((e) => e.toJson()).toList();
    await _prefs.setString(_key, jsonEncode(jsonList));
  }

  Future<void> addTask(Task task) async {
    state = [...state, task];
    await _save();
  }

  Future<void> toggleTask(String taskId) async {
    state = [
      for (final t in state)
        if (t.id == taskId) t.copyWith(isCompleted: !t.isCompleted) else t
    ];
    await _save();
  }
  
  Future<void> deleteTask(String taskId) async {
    state = state.where((t) => t.id != taskId).toList();
    await _save();
  }
}

final rewardsProvider = StateNotifierProvider<RewardsNotifier, List<Reward>>((ref) {
    final prefs = ref.watch(sharedPreferencesProvider);
    return RewardsNotifier(prefs);
});

class RewardsNotifier extends StateNotifier<List<Reward>> {
    final SharedPreferences _prefs;
    static const _key = 'rewards';

    RewardsNotifier(this._prefs) : super([]) {
        _load();
    }

    void _load() {
        final jsonString = _prefs.getString(_key);
        if (jsonString != null) {
            final List<dynamic> jsonList = jsonDecode(jsonString);
            state = jsonList.map((e) => Reward.fromJson(e)).toList();
        }
    }

    Future<void> _save() async {
        final jsonList = state.map((e) => e.toJson()).toList();
        await _prefs.setString(_key, jsonEncode(jsonList));
    }

    Future<void> addReward(Reward reward) async {
        state = [...state, reward];
        await _save();
    }

    Future<void> deleteReward(String rewardId) async {
      state = state.where((r) => r.id != rewardId).toList();
      await _save();
    }
}
