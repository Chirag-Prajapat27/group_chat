import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/model/user_model.dart';
import 'create_group_controller.dart';

class CreateGroupScreen extends GetView<CreateGroupController> {
  const CreateGroupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Group"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: controller.groupNameController,
              decoration: InputDecoration(
                hintText: "Enter group name",
                prefixIcon: const Icon(Icons.group),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          // Selected members count
          Obx(() => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Selected Members: ${controller.selectedUsers.length}",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          )),

          const SizedBox(height: 10),

          Expanded(
            child: Obx(() {
              if (controller.users.isEmpty) {
                return const Center(child: Text("No users found"));
              }

              return ListView.separated(
                itemCount: controller.users.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final UserModel user = controller.users[index];
                  final isSelected = controller.isSelected(user);

                  return ListTile(
                    leading: CircleAvatar(
                      radius: 24,
                      backgroundImage: user.profile.isNotEmpty
                          ? NetworkImage(user.profile)
                          : null,
                      child: user.profile.isEmpty
                          ? Text(
                        user.name.isNotEmpty
                            ? user.name[0].toUpperCase()
                            : "?",
                      )
                          : null,
                    ),
                    title: Text(
                      user.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(user.phone),
                    trailing: Icon(
                      isSelected
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: isSelected ? Colors.green : Colors.grey,
                    ),
                    onTap: () => controller.toggleUser(user),
                  );
                },
              );
            }),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(() {
            return SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : controller.createGroup,
                child: controller.isLoading.value
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Create Group"),
              ),
            );
          }),
        ),
      ),
    );
  }
}
