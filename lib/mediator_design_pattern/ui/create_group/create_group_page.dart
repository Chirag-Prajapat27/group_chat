import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../mediator_design_pattern/models/app_user_model.dart';
import '../all_users/all_users_controller.dart';
import 'create_group_page_controller.dart';

class CreateGroupPage extends GetView<CreateGroupPageController> {
  const CreateGroupPage({super.key});

  @override
  Widget build(BuildContext context) {
    // We reuse AllUsersController if already available
    final allUsersController = Get.put(AllUsersController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Group'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildGroupNameField(),
          const SizedBox(height: 8),
          Expanded(
            child: Obx(() {
              if (allUsersController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (allUsersController.users.isEmpty) {
                return const Center(child: Text('No users found'));
              }

              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: allUsersController.users.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final AppUserModel user = allUsersController.users[index];
                  final isSelected = controller.selectedUsers
                      .any((element) => element.uid == user.uid);

                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => controller.toggleUser(user),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.blue.withValues(alpha: 0.08)
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? Colors.blue
                              : Colors.transparent,
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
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
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Icon(
                            isSelected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: isSelected ? Colors.blue : Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          _buildCreateButton(),
        ],
      ),
    );
  }

  Widget _buildGroupNameField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: TextField(
        controller: controller.groupNameController,
        decoration: InputDecoration(
          hintText: 'Enter group name',
          prefixIcon: const Icon(Icons.group),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  Widget _buildCreateButton() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Obx(() {
          return SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: controller.isCreating.value
                  ? null
                  : controller.createGroup,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: controller.isCreating.value
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Obx(() => Text(
                'Create Group (${controller.selectedUsers.length})',
                style: const TextStyle(fontSize: 16),
              )),
            ),
          );
        }),
      ),
    );
  }
}
