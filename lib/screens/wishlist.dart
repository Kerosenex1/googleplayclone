import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'appdetailscreen.dart';

class WishlistScreen extends StatefulWidget {
  final bool isDark;
  const WishlistScreen({super.key, required this.isDark});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  Set<String> selectedApps = {};

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final textColor = widget.isDark ? Colors.white : Colors.black;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Wishlist')),
        body: const Center(
          child: Text('Please sign in to view your wishlist.'),
        ),
      );
    }

    final wishlistRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('wishlist');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
        actions: [
          if (selectedApps.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                for (final appName in selectedApps) {
                  await wishlistRef.doc(appName).delete();
                }
                setState(() {
                  selectedApps.clear();
                });
              },
            ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: wishlistRef.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('Your wishlist is empty.'));
          }
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final app = docs[index].data() as Map<String, dynamic>;
              final appName = app['name'];
              final isSelected = selectedApps.contains(appName);

              return ListTile(
                leading: Image.asset(app['icon'], width: 40, height: 40),
                title: Text(app['name'], style: TextStyle(color: textColor)),
                subtitle: Text(
                  app['desc'],
                  style: TextStyle(color: textColor.withOpacity(0.7)),
                ),
                trailing: Checkbox(
                  value: isSelected,
                  onChanged: (checked) {
                    setState(() {
                      if (checked == true) {
                        selectedApps.add(appName);
                      } else {
                        selectedApps.remove(appName);
                      }
                    });
                  },
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          AppDetailScreen(app: app, isDark: widget.isDark),
                    ),
                  );
                },
                onLongPress: () {
                  setState(() {
                    if (isSelected) {
                      selectedApps.remove(appName);
                    } else {
                      selectedApps.add(appName);
                    }
                  });
                },
              );
            },
          );
        },
      ),
    );
  }
}
