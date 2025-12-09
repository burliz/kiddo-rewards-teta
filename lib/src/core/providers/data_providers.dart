import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kiddo_rewards/src/common/models/child.dart';
import 'package:kiddo_rewards/src/common/models/task.dart';
import 'package:kiddo_rewards/src/common/models/reward.dart';

// Children Provider
class ChildrenNotifier extends Notifier<List<Child>> {
  @override
  List<Child> build() {
    return [
      Child(id: '1', name: 'Alice', age: 6, avatar: 'assets/avatars/avatar_1.png', stars: 120),
      Child(id: '2', name: 'Bob', age: 8, avatar: 'assets/avatars/avatar_2.png', stars: 85),
    ];
  }

  void addChild(Child child) {
    state = [...state, child];
  }

  void updateStars(String childId, int delta) {
    state = [
      for (final child in state)
        if (child.id == childId)
          child.copyWith(stars: child.stars + delta)
        else
          child
    ];
  }
}

final childrenProvider = NotifierProvider<ChildrenNotifier, List<Child>>(ChildrenNotifier.new);

// Tasks Provider
class TasksNotifier extends Notifier<List<Task>> {
  @override
  List<Task> build() {
    return [
      Task(id: '1', title: 'Brush Teeth', stars: 2, iconName: 'brush', isCompleted: false),
      Task(id: '2', title: 'Make Bed', stars: 5, iconName: 'bed', isCompleted: true),
      Task(id: '3', title: 'Read Book', stars: 10, iconName: 'book', isCompleted: false),
    ];
  }

  void toggleTask(String taskId) {
    state = [
      for (final task in state)
        if (task.id == taskId)
          task.copyWith(isCompleted: !task.isCompleted)
        else
          task
    ];
  }
}

final tasksProvider = NotifierProvider<TasksNotifier, List<Task>>(TasksNotifier.new);

// Selected Child Provider
class SelectedChildNotifier extends Notifier<String?> {
  @override
  String? build() => '1';
  
  void select(String? id) {
    state = id;
  }
}

final selectedChildIdProvider = NotifierProvider<SelectedChildNotifier, String?>(SelectedChildNotifier.new);

final rewardsProvider = Provider<List<Reward>>((ref) {
  return [
    Reward(id: '1', title: 'Screen Time (30m)', cost: 50, image: 'assets/rewards/screen.png'),
    Reward(id: '2', title: 'Ice Cream', cost: 100, image: 'assets/rewards/icecream.png'),
    Reward(id: '3', title: 'New Toy', cost: 500, image: 'assets/rewards/toy.png'),
  ];
});
