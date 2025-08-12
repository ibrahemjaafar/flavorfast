import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flavorfast/Auth/signin.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool isUpdating = false;
  late Future<Map<String, dynamic>> _userDataFuture;

  Future<Map<String, dynamic>> _loadUserData() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final userDoc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      return userDoc.data() ?? {};
    } catch (e) {
      print('Error loading user data: $e');
      throw e;
    }
  }

  @override
  void initState() {
    super.initState();
    _userDataFuture = _loadUserData();
  }

  void _refreshUserData() {
    setState(() {
      _userDataFuture = _loadUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        body: FutureBuilder<Map<String, dynamic>>(
          future: _userDataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(
                  color: Ccolor.primary,
                ),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Error loading profile data',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Please try again',
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _refreshUserData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Ccolor.primary,
                      ),
                      child: Text('Retry', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
            }

            final userData = snapshot.data!;

            return Column(
              children: [
                SizedBox(height: size.height * 0.05),
                SizedBox(
                  width: size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(150),
                          image: DecorationImage(
                            image: AssetImage('assets/images/profile.jpg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Text(''),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                SizedBox(
                  width: size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        userData['name']?.toString() ?? 'Unknown User',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      )
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.1),
                _buildProfileRow(
                  context,
                  size,
                  Icons.person_outlined,
                  'name',
                  userData['name']?.toString() ?? '',
                  true,
                  userData,
                ),
                SizedBox(height: 10),
                _buildProfileRow(
                  context,
                  size,
                  Icons.phone_outlined,
                  'Phone number',
                  userData['phone']?.toString() ?? '',
                  false,
                  userData,
                ),
                SizedBox(height: 10),
                _buildProfileRow(
                  context,
                  size,
                  Icons.location_on_outlined,
                  'user address',
                  userData['address']?.toString() ?? '',
                  true,
                  userData,
                ),
                SizedBox(height: size.height * 0.1),
                InkWell(
                  onTap: () => _showLogoutDialog(context),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Ccolor.primary,
                    ),
                    height: 56,
                    width: size.width * 0.7,
                    child: Center(
                      child: Text(
                        'Log Out',
                        style: TextStyle(color: Ccolor.white),
                      ),
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileRow(
    BuildContext context,
    Size size,
    IconData icon,
    String label,
    String value,
    bool isEditable,
    Map<String, dynamic> userData,
  ) {
    return Row(
      children: [
        SizedBox(width: size.width * 0.1),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(42),
            color: Color(0xffF7F8FB),
          ),
          width: 42,
          height: 42,
          child: Icon(
            icon,
            color: Color(0xff324A59),
          ),
        ),
        SizedBox(width: size.width * 0.04),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(color: Color(0xffAAAAAA), fontSize: 10),
            ),
            Text(
              value.isEmpty ? 'Not set' : value,
              style: TextStyle(
                color: Color(0xff324A59),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
        Expanded(child: SizedBox()),
        if (isEditable)
          IconButton(
            onPressed: () {
              final fieldName = label == 'name' ? 'name' : 'address';
              _showEditDialog(fieldName, value, userData);
            },
            icon: Icon(
              Icons.edit_outlined,
              size: 24,
              color: Color(0xff324A59),
            ),
          ),
        SizedBox(width: size.width * 0.1),
      ],
    );
  }

  Future<void> _updateUserData(String field, String newValue, Map<String, dynamic> userData) async {
    if (newValue.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Field cannot be empty'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isUpdating = true;
    });

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .update({field: newValue});

      setState(() {
        isUpdating = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${field} updated successfully'),
          backgroundColor: Colors.green,
        ),
      );

      // Refresh the user data
      _refreshUserData();
    } catch (e) {
      setState(() {
        isUpdating = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error updating ${field}: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showEditDialog(String field, String currentValue, Map<String, dynamic> userData) {
    final TextEditingController controller =
        TextEditingController(text: currentValue);
    final String fieldTitle = field == 'name' ? 'Name' : 'Address';

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit $fieldTitle'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isUpdating)
                Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: LinearProgressIndicator(color: Ccolor.primary),
                ),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: fieldTitle,
                  hintText: 'Enter your $fieldTitle',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Ccolor.primary),
                  ),
                ),
                maxLines: field == 'address' ? 3 : 1,
                textCapitalization: TextCapitalization.words,
                enabled: !isUpdating,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isUpdating ? null : () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: TextStyle(color: Color(0xff666666)),
              ),
            ),
            ElevatedButton(
              onPressed: isUpdating ? null : () {
                Navigator.of(context).pop();
                _updateUserData(field, controller.text.trim(), userData);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Ccolor.primary,
                foregroundColor: Colors.white,
              ),
              child: isUpdating 
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(
          builder: (context) => Signin(),
        ),
      );
    } catch (e) {
      print('Error logging out: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error logging out: $e')),
      );
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Logout'),
          content: Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: TextStyle(color: Color(0xff666666)),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _logout();
              },
              child: Text(
                'Logout',
                style: TextStyle(color: Ccolor.primary),
              ),
            ),
          ],
        );
      },
    );
  }
}