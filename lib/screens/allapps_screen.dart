import 'package:flutter/material.dart';
import 'apps.dart'; // adjust the import path if needed
import 'appdetailscreen.dart';

class AllAppsScreen extends StatelessWidget {
  final bool isDark;
  const AllAppsScreen({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : Colors.black;
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Apps"),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: apps.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final app = apps[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                app['icon'] as String,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              app['name'] as String,
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              "${app['desc']}\nSize: ${app['size']}  •  ⭐ ${app['rating']}",
              style: TextStyle(color: textColor.withOpacity(0.7), fontSize: 12),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AppDetailScreen(app: app, isDark: isDark),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
