import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kiddo_rewards/src/common/models/child.dart';
import 'package:kiddo_rewards/src/core/providers/data_providers.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AddChildScreen extends ConsumerStatefulWidget {
  const AddChildScreen({super.key});

  @override
  ConsumerState<AddChildScreen> createState() => _AddChildScreenState();
}

class _AddChildScreenState extends ConsumerState<AddChildScreen> {
  final _nameController = TextEditingController();
  int _selectedAge = 5;
  String _selectedAvatar = 'assets/avatars/avatar_1.png'; // Default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Child'),
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Choose Avatar', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SizedBox(
              height: 120,
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: 8, 
                itemBuilder: (context, index) {
                  final avatarPath = 'assets/avatars/avatar_${index + 1}.png';
                  final isSelected = _selectedAvatar == avatarPath;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedAvatar = avatarPath),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFE0E7FF) : Colors.grey[100],
                        shape: BoxShape.circle,
                        border: isSelected ? Border.all(color: const Color(0xFF3F76E5), width: 3) : null,
                      ),
                      child: const Icon(LucideIcons.user), // Placeholder for image
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            const Text('Child Name', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                hintText: 'Enter name',
              ),
            ),
            const SizedBox(height: 24),
            const Text('Age', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<int>(
              value: _selectedAge,
              onChanged: (value) {
                if (value != null) setState(() => _selectedAge = value);
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: List.generate(
                14,
                (index) => DropdownMenuItem(
                  value: index + 3,
                  child: Text('${index + 3} years'),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                if (_nameController.text.isNotEmpty) {
                  final newChild = Child(
                    id: DateTime.now().toString(),
                    name: _nameController.text,
                    age: _selectedAge,
                    avatar: _selectedAvatar,
                    stars: 0,
                  );
                  ref.read(childrenProvider.notifier).addChild(newChild);
                  context.pop();
                }
              },
              child: const Text('Save Child'),
            ),
          ],
        ),
      ),
    );
  }
}
