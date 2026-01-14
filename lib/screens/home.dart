// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:googleplay/screens/allapps_screen.dart';
import 'package:googleplay/screens/appdetailscreen.dart';
import 'package:googleplay/screens/notifcation_screen.dart';
import 'package:googleplay/screens/login.dart';
import 'package:googleplay/screens/wishlist.dart';
//import 'package:firebase_auth/firebase_auth.dart';
import 'apps.dart';

class HomeScreen extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;
  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    //print('Current user: ${FirebaseAuth.instance.currentUser}');
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(112),
          child: SafeArea(
            bottom: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 24, // More space on left
                    right: 24, // More space on right
                    top: 8,
                    bottom: 4,
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        // makes button pressable, for login
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  const LoginPage(), //  Replace with your Login page widget
                            ),
                          );
                        },
                        child: Image.asset(
                          'assets/images/splashicon.png',
                          width: 40,
                          height: 40,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.notifications_none),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  NotificationsScreen(isDark: isDark),
                            ),
                          );
                        },
                      ),
                      PopupMenuButton<String>(
                        icon: const Icon(Icons.menu),
                        onSelected: (value) {
                          if (value == 'dark') {
                            onThemeChanged(true);
                          } else if (value == 'light') {
                            onThemeChanged(false);
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'dark',
                            child: Row(
                              children: [
                                const Icon(Icons.dark_mode, size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  'Dark Theme',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'light',
                            child: Row(
                              children: [
                                const Icon(Icons.light_mode, size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  'Light Theme',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                TabBar(
                  isScrollable: true,
                  indicatorColor: isDark ? Colors.white : Colors.black,
                  tabs: const [
                    Tab(text: 'For you'),
                    Tab(text: 'Top charts'),
                    Tab(text: 'Categories'),
                    Tab(text: 'Family'),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            PopularAppsTab(isDark: isDark),
            const Center(child: Text('Top charts')),
            const Center(child: Text('Categories')),
            const Center(child: Text('Family')),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            //icon: const Icon(Icons.favorite),
            label: const Text('Show Wishlist'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => WishlistScreen(isDark: isDark),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class PopularAppsTab extends StatelessWidget {
  final bool isDark;
  const PopularAppsTab({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : Colors.black;
    final reversedApps = apps.reversed.toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Popular apps',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              IconButton(
                //more apps
                icon: Icon(Icons.arrow_forward, color: textColor),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AllAppsScreen(isDark: isDark),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ohrzion for list style apps
          SizedBox(
            height: 140,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              scrollDirection: Axis.horizontal,
              itemCount: apps.length,
              separatorBuilder: (_, __) => const SizedBox(width: 28),
              itemBuilder: (context, index) {
                final app = apps[index];
                return InkWell(
                  //inkwell for pressable images
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            AppDetailScreen(app: app, isDark: isDark),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          app['icon'] as String,
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: 90,
                        child: Text(
                          app['name'] as String,
                          style: TextStyle(color: textColor, fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow
                              .ellipsis, // fills with "..." if too long
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            app['rating'] as String,
                            style: TextStyle(
                              color: textColor.withOpacity(0.7),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.star,
                            color: textColor.withOpacity(0.7),
                            size: 13,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          // vertical scrolling icons
          SizedBox(
            height: 230,
            child: PageView.builder(
              itemCount: (apps.length / 3).ceil(), // over 3 to figure out how many pages needed
              itemBuilder: (context, pageIndex) {
                final start = pageIndex * 3;
                final end = start + 3;
                final pageApps = reversedApps.sublist(
                  start,
                  end > reversedApps.length ? reversedApps.length : end,
                );
                return Column(
                  children: pageApps.map((app) {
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
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        "${app['desc']}\nSize: ${app['size']}  •  ⭐ ${app['rating']}",
                        style: TextStyle(
                          color: textColor.withOpacity(0.7),
                          fontSize: 12,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                AppDetailScreen(app: app, isDark: isDark),
                          ),
                        );
                      },
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
