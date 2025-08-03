import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled/screens/activity_details_screen2.dart';

import 'settings_screen.dart';
import 'activity_details_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String selectedTab = 'created';

  Map<String, dynamic>? userData;
  List<Map<String, dynamic>> activities = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadUserDataAndActivities();
  }

  Future<List<Map<String, dynamic>>> getJoinedActivities(String userId) async {
    final activitiesQuery =
        await FirebaseFirestore.instance.collection('activities').get();

    print(
      'Debug: Total activities in database: ${activitiesQuery.docs.length}',
    );

    // Debug: Show structure of first few activities
    for (int i = 0; i < activitiesQuery.docs.length && i < 3; i++) {
      var doc = activitiesQuery.docs[i];
      var data = doc.data();
      print(
        'Debug: Activity ${doc.id} - Name: ${data['name']}, Creator fields: ${data.keys.where((key) => key.contains('creator') || key.contains('user') || key.contains('owner')).toList()}',
      );
      print('Debug: Activity ${doc.id} - All fields: ${data.keys.toList()}');
    }

    List<Map<String, dynamic>> joinedActivities = [];

    for (var doc in activitiesQuery.docs) {
      final joinedUserDoc =
          await doc.reference.collection('participants').doc(userId).get();
      if (joinedUserDoc.exists) {
        var data = doc.data();
        data['id'] = doc.id;
        print('Debug: Found joined activity ${doc.id} - Name: ${data['name']}');
        joinedActivities.add(data);
      }
    }

    print('Debug: Total joined activities found: ${joinedActivities.length}');
    return joinedActivities;
  }

  Future<void> loadUserDataAndActivities() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    final user = FirebaseAuth.instance.currentUser;

    try {
      final userDoc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user!.uid)
              .get();

      if (!userDoc.exists) {
        setState(() {
          errorMessage = 'لا يوجد بيانات للمستخدم';
          isLoading = false;
        });
        return;
      }
      userData = userDoc.data();

      if (selectedTab == 'created') {
        // First, let's see all activities and their creator information
        final allActivitiesQuery =
            await FirebaseFirestore.instance.collection('activities').get();
        print('Debug: Checking all activities for creator information...');

        // Show all organizer names to help identify user's activities
        print('Debug: All organizer names in activities:');
        Set<String> organizerNames = {};
        for (var doc in allActivitiesQuery.docs) {
          var data = doc.data();
          String organizer = data['organizer'] ?? 'Unknown';
          organizerNames.add(organizer);
          print(
            'Debug: Activity ${doc.id} - Name: ${data['name']}, Organizer: $organizer',
          );
        }
        print('Debug: Unique organizer names: ${organizerNames.toList()}');

        for (var doc in allActivitiesQuery.docs) {
          var data = doc.data();
          print(
            'Debug: Activity ${doc.id} - Name: ${data['name']}, Creator: ${data['creatorId'] ?? 'NO creatorId'}, User: ${data['userId'] ?? 'NO userId'}, Owner: ${data['owner'] ?? 'NO owner'}',
          );
          print(
            'Debug: Activity ${doc.id} - All available fields: ${data.keys.toList()}',
          );
        }

        // Try to find activities by organizer name or other criteria
        final activitiesQuery =
            await FirebaseFirestore.instance
                .collection('activities')
                .where('creatorId', isEqualTo: user.uid)
                .get();

        print(
          'Debug: Found ${activitiesQuery.docs.length} created activities for user ${user.uid}',
        );

        activities =
            activitiesQuery.docs.map((doc) {
              var d = doc.data();
              d['id'] = doc.id;
              print(
                'Debug: Activity ${doc.id} - Name: ${d['name']}, Creator: ${d['creatorId']}',
              );
              return d;
            }).toList();

        // If no activities found, try to find by organizer name
        if (activities.isEmpty) {
          print(
            'Debug: No activities found with creatorId, trying to find by organizer name...',
          );
          final organizerQuery =
              await FirebaseFirestore.instance
                  .collection('activities')
                  .where('organizer', isEqualTo: userData?['name'] ?? '')
                  .get();

          print(
            'Debug: Found ${organizerQuery.docs.length} activities with organizer name: ${userData?['name']}',
          );

          activities =
              organizerQuery.docs.map((doc) {
                var d = doc.data();
                d['id'] = doc.id;
                print(
                  'Debug: Found activity by organizer: ${doc.id} - Name: ${d['name']}',
                );
                return d;
              }).toList();
        }

        // Sort the activities in memory instead of in the query
        activities.sort((a, b) {
          Timestamp? aTime = a['createdAt'] as Timestamp?;
          Timestamp? bTime = b['createdAt'] as Timestamp?;
          if (aTime == null && bTime == null) return 0;
          if (aTime == null) return 1;
          if (bTime == null) return -1;
          return bTime.compareTo(aTime); // Descending order
        });
      } else {
        // جلب الأنشطة التي انضم إليها المستخدم
        activities = await getJoinedActivities(user.uid);
        print(
          'Debug: Found ${activities.length} joined activities for user ${user.uid}',
        );
      }

      setState(() {
        isLoading = false;
        errorMessage = '';
      });
    } catch (e) {
      setState(() {
        errorMessage = 'حدث خطأ أثناء التحميل';
        isLoading = false;
      });
    }
  }

  void switchTab(String tab) {
    if (tab == selectedTab) return;
    selectedTab = tab;
    activities = [];
    setState(() {
      isLoading = true;
      errorMessage = '';
    });
    loadUserDataAndActivities();
  }

  String formatTimestamp(Timestamp? timestamp) {
    if (timestamp == null) return 'بدون وقت';
    final date = timestamp.toDate().toLocal();
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} "
        "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
  }

  // Method to fix existing activities by adding creatorId
  Future<void> _fixExistingActivities() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      // Get all activities
      final allActivitiesQuery =
          await FirebaseFirestore.instance.collection('activities').get();

      for (var doc in allActivitiesQuery.docs) {
        var data = doc.data();

        // Check if this activity doesn't have creatorId but has organizer matching user name
        if (data['creatorId'] == null &&
            data['organizer'] == userData?['name']) {
          print('Debug: Fixing activity ${doc.id} - Name: ${data['name']}');

          // Add creatorId to this activity
          await doc.reference.update({'creatorId': user.uid});

          print('Debug: Successfully added creatorId to activity ${doc.id}');
        }
      }

      // Reload activities after fixing
      loadUserDataAndActivities();
    } catch (e) {
      print('Debug: Error fixing activities: $e');
    }
  }

  // Method to fix activities by specific organizer name
  Future<void> _fixActivitiesByOrganizer(String organizerName) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      print('Debug: Fixing activities with organizer name: $organizerName');

      // Get activities with specific organizer name
      final activitiesQuery =
          await FirebaseFirestore.instance
              .collection('activities')
              .where('organizer', isEqualTo: organizerName)
              .get();

      print(
        'Debug: Found ${activitiesQuery.docs.length} activities with organizer: $organizerName',
      );

      for (var doc in activitiesQuery.docs) {
        var data = doc.data();
        if (data['creatorId'] == null) {
          print('Debug: Fixing activity ${doc.id} - Name: ${data['name']}');

          // Add creatorId to this activity
          await doc.reference.update({'creatorId': user.uid});

          print('Debug: Successfully added creatorId to activity ${doc.id}');
        }
      }

      // Reload activities after fixing
      loadUserDataAndActivities();
    } catch (e) {
      print('Debug: Error fixing activities: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text('الملف الشخصي')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('الملف الشخصي')),
        body: Center(child: Text(errorMessage)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('الملف الشخصي'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage:
                  userData != null && userData!['photoUrl'] != null
                      ? NetworkImage(userData!['photoUrl'])
                      : AssetImage('assets/images/profile.png')
                          as ImageProvider,
            ),
            SizedBox(height: 10),
            Text(
              userData?['name'] ?? '',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            if (userData?['bio'] != null &&
                userData!['bio'].toString().trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  userData!['bio'],
                  style: TextStyle(color: Colors.grey[700], fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => switchTab('created'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        selectedTab == 'created'
                            ? Colors.amber
                            : Colors.grey[300],
                  ),
                  child: Text(
                    'الأنشطة المنشأة',
                    style: TextStyle(
                      color:
                          selectedTab == 'created'
                              ? Colors.white
                              : Colors.black,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => switchTab('joined'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        selectedTab == 'joined'
                            ? Colors.amber
                            : Colors.grey[300],
                  ),
                  child: Text(
                    'الأنشطة المنضم لها',
                    style: TextStyle(
                      color:
                          selectedTab == 'joined' ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            activities.isEmpty
                ? Column(
                  children: [
                    Text('لا توجد أنشطة'),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _fixExistingActivities,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: Text('إصلاح الأنشطة الموجودة'),
                    ),
                    SizedBox(height: 10),
                    Text('أو اختر اسم المنظم:', style: TextStyle(fontSize: 16)),
                    SizedBox(height: 10),
                    // Add buttons for common organizer names
                    Wrap(
                      spacing: 8,
                      children: [
                        ElevatedButton(
                          onPressed:
                              () => _fixActivitiesByOrganizer('منظم غير معروف'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                          child: Text('منظم غير معروف'),
                        ),
                        ElevatedButton(
                          onPressed: () => _fixActivitiesByOrganizer('Zaid'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                          ),
                          child: Text('Zaid'),
                        ),
                        ElevatedButton(
                          onPressed: () => _fixActivitiesByOrganizer('زيد'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            foregroundColor: Colors.white,
                          ),
                          child: Text('زيد'),
                        ),
                      ],
                    ),
                  ],
                )
                : ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: activities.length,
                  itemBuilder: (context, index) {
                    var data = activities[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading:
                            data['imagePath'] != null
                                ? Image.network(
                                  data['imagePath'],
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                )
                                : Icon(
                                  Icons.local_activity,
                                  color: Colors.amber,
                                ),
                        title: Text(data['name'] ?? ''),
                        subtitle: Text(
                          formatTimestamp(data['createdAt'] as Timestamp?),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (_) => ActivityDetailsScreen2(
                                    activityId: data['id'],
                                  ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
          ],
        ),
      ),
    );
  }
}
