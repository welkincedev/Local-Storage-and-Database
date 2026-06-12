import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/user.dart';
import 'editProfileScreen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  // ============ VARIABLES ============

  late SharedPreferences _prefs;

  User? _user;

  bool _isLoading = true;

  static const String _userKey = 'user_data';

  // ============ LIFECYCLE ============

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // ============ DATA LOADING ============

  Future<void> _loadUserData() async {
    try {
      _prefs = await SharedPreferences.getInstance();

      String? userJson = _prefs.getString(_userKey);

      User loadedUser;

      if (userJson != null && userJson.isNotEmpty) {
        Map<String, dynamic> userMap =
            jsonDecode(userJson) as Map<String, dynamic>;

        loadedUser = User.fromMap(userMap);
      } else {
        loadedUser = User.empty();
      }

      setState(() {
        _user = loadedUser;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      _showErrorSnackBar('Error loading data: $e');
    }
  }

  // ============ DATA SAVING ============

  Future<void> _saveUserData(User user) async {
    try {
      Map<String, dynamic> userMap = user.toMap();

      String userJson = jsonEncode(userMap);

      await _prefs.setString(_userKey, userJson);

      setState(() {
        _user = user;
      });

      if (mounted) {
        _showSuccessSnackBar('Profile saved successfully');
      }
    } catch (e) {
      _showErrorSnackBar('Error saving data: $e');
    }
  }

  // ============ DELETE DATA ============

  Future<void> _deleteAllData() async {
    try {
      bool? confirmed = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Delete All Data?'),
            content: const Text('This will erase all saved data.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          );
        },
      );

      if (confirmed == true) {
        await _prefs.remove(_userKey);

        setState(() {
          _user = User.empty();
        });

        if (mounted) {
          _showSuccessSnackBar('All data removed');
        }
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Error deleting data: $e');
      }
    }
  }

  // ============ SNACKBAR ============

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ),
    );
  }

  // ============ NAVIGATION ============

  Future<void> _navigateToEditProfile() async {
    final updatedUser = await Navigator.push<User>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(user: _user ?? User.empty()),
      ),
    );

    if (updatedUser != null) {
      await _saveUserData(updatedUser);
    }
  }

  // ============ UI ============

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Settings Manager'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'edit') {
                _navigateToEditProfile();
              } else if (value == 'delete') {
                _deleteAllData();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'edit', child: Text('Edit Profile')),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete All Data',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ],
      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _user == null
          ? const Center(child: Text('No Data Found'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.deepPurple,
                    child: Text(
                      _user!.name.isNotEmpty
                          ? _user!.name[0].toUpperCase()
                          : 'U',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    _user!.name.isNotEmpty ? _user!.name : 'No Name',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(_user!.email.isNotEmpty ? _user!.email : 'No Email'),

                  const SizedBox(height: 30),

                  _buildInfoTile(Icons.person, 'Name', _user!.name),

                  _buildInfoTile(Icons.email, 'Email', _user!.email),

                  _buildInfoTile(Icons.phone, 'Phone', _user!.phone),

                  _buildInfoTile(
                    Icons.cake,
                    'Age',
                    _user!.age > 0 ? '${_user!.age}' : 'Not Set',
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _navigateToEditProfile,
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Profile'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(label),
        subtitle: Text(value.isNotEmpty ? value : 'Not Set'),
      ),
    );
  }
}
