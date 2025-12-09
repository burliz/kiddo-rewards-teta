import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../core/providers/data_provider.dart';
import '../../models/task.dart';
import '../../models/reward.dart';

class ChildProfileScreen extends ConsumerWidget {
  final String childId;

  const ChildProfileScreen({super.key, required this.childId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final children = ref.watch(childrenProvider);
    final child = children.firstWhere(
      (c) => c.id == childId,
      orElse: () => throw Exception('Child not found'),
    );
    
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(child.name),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Tasks'),
              Tab(text: 'Rewards'),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              color: Theme.of(context).primaryColor.withValues(alpha: 0.05),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                    child: Text(
                      child.name[0],
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${child.points} Points',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      Text('${child.age} years old'),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _TasksList(childId: childId),
                  _RewardsList(childId: childId),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TasksList extends ConsumerWidget {
  final String childId;
  const _TasksList({required this.childId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allTasks = ref.watch(tasksProvider);
    final tasks = allTasks.where((t) => t.childId == childId).toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length + 1,
      itemBuilder: (context, index) {
        if (index == tasks.length) {
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: ElevatedButton.icon(
              onPressed: () => _showAddTaskDialog(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Add Task'),
            ),
          );
        }
        
        final task = tasks[index];
        return Card(
          child: CheckboxListTile(
            title: Text(task.title),
            subtitle: Text('${task.points} pts'),
            value: task.isCompleted,
            onChanged: (value) {
              ref.read(tasksProvider.notifier).toggleTask(task.id);
              if (value == true) {
                ref.read(childrenProvider.notifier).addPoints(childId, task.points);
              } else {
                ref.read(childrenProvider.notifier).deductPoints(childId, task.points);
              }
            },
            secondary: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => ref.read(tasksProvider.notifier).deleteTask(task.id),
            ),
          ),
        );
      },
    );
  }

  void _showAddTaskDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final pointsController = TextEditingController(text: '10');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Task Title'),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: pointsController,
              decoration: const InputDecoration(labelText: 'Points'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty && pointsController.text.isNotEmpty) {
                ref.read(tasksProvider.notifier).addTask(
                  Task(
                    childId: childId,
                    title: titleController.text,
                    points: int.parse(pointsController.text),
                  ),
                );
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

class _RewardsList extends ConsumerWidget {
  final String childId;
  const _RewardsList({required this.childId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allRewards = ref.watch(rewardsProvider);
    final rewards = allRewards.where((r) => r.childId == childId).toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: rewards.length + 1,
      itemBuilder: (context, index) {
        if (index == rewards.length) {
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: ElevatedButton.icon(
              onPressed: () => _showAddRewardDialog(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Add Reward'),
            ),
          );
        }

        final reward = rewards[index];
        return Card(
          child: ListTile(
            title: Text(reward.title),
            subtitle: Text('${reward.cost} pts'),
            trailing: ElevatedButton(
              onPressed: () {
                final child = ref.read(childrenProvider).firstWhere((c) => c.id == childId);
                if (child.points >= reward.cost) {
                  ref.read(childrenProvider.notifier).deductPoints(childId, reward.cost);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Redeemed ${reward.title}!')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Not enough points!')),
                  );
                }
              },
              child: const Text('Redeem'),
            ),
            onLongPress: () => ref.read(rewardsProvider.notifier).deleteReward(reward.id),
          ),
        );
      },
    );
  }

  void _showAddRewardDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final costController = TextEditingController(text: '50');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Reward'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Reward Title'),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: costController,
              decoration: const InputDecoration(labelText: 'Cost'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty && costController.text.isNotEmpty) {
                ref.read(rewardsProvider.notifier).addReward(
                  Reward(
                    childId: childId,
                    title: titleController.text,
                    cost: int.parse(costController.text),
                  ),
                );
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
