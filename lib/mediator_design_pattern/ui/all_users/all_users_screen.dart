import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../mediator_design_pattern/models/app_user_model.dart';
import 'all_users_controller.dart';

class AllUsersScreen extends GetView<AllUsersController> {
  const AllUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Users'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.users.isEmpty) {
          return const Center(
            child: Text(
              'No users found',
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: controller.users.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final AppUserModel user = controller.users[index];

            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => controller.openChatWithUser(user),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      child: Text(
                        user.name.isNotEmpty
                            ? user.name[0].toUpperCase()
                            : 'U',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        user.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(
                      user.isOnline ? Icons.circle : Icons.access_time,
                      size: 14,
                      color: user.isOnline ? Colors.green : Colors.grey,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
