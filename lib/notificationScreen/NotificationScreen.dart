import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import 'notification controller.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NotificationController>();

    return Scaffold(
      appBar: AppBar(title: const Text("Notifications"), centerTitle: true),
      body: Obx(() {
        if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
        if (controller.notifications.isEmpty) return const Center(child: Text("No notifications yet"));

        return ListView.builder(
          itemCount: controller.notifications.length,
          itemBuilder: (context, index) {
            final item = controller.notifications[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: item.isRead ? Colors.grey[200] : Colors.blue[100],
                child: Icon(Icons.notifications, color: item.isRead ? Colors.grey : Colors.blue),
              ),
              title: Text(item.title, style: TextStyle(fontWeight: item.isRead ? FontWeight.normal : FontWeight.bold)),
              subtitle: Text(item.message),
              trailing: Text(item.createdAt, style: const TextStyle(fontSize: 10)),
              onTap: () => controller.markAsRead(item.id),
            );
          },
        );
      }),
    );
  }
}