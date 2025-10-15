import 'package:connexistechnologies/screens/home/home_screen.dart';
import 'package:connexistechnologies/screens/profile/profile_screen.dart';
import 'package:connexistechnologies/screens/tracker/tracker_screen.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:flutter/material.dart';

class Menu extends StatefulWidget {
  @override
  _MenuState createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            child: Text(
              'Connexis',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 18.0,
              ),
            ),
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
          ),
          ListTile(
            title: Text(
              'Dashboard',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            leading: Icon(
              Icons.dashboard,
              color: Colors.blue.shade500,
            ),
            onTap: () {
              Navigator.pushReplacementNamed(context, HomeScreen.id);
            },
          ),
          Divider(),
          ListTile(
            title: Text(
              'My Profile',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            leading: Icon(
              Icons.person,
              color: Colors.blue.shade500,
            ),
            onTap: () {
              Navigator.pushReplacementNamed(context, ProfileScreen.id);
            },
          ),
          Divider(),
          ListTile(
            title: Text(
              'Tracker',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            leading: Icon(
              Icons.map,
              color: Colors.blue.shade500,
            ),
            onTap: () {
              Navigator.pushReplacementNamed(context, TrackerScreen.id);
            },
          ),
          Divider(),
          ListTile(
            title: Text(
              'Logout',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            leading: Icon(
              Icons.exit_to_app,
              color: Colors.blue.shade500,
            ),
            onTap: () {
              this._logout();
            },
          ),
        ],
      ),
    );
  }

  void _logout() async {
    // final AuthService _authService = AuthService();
    // final SecureStorage _storage = SecureStorage();
    // var response = await _authService.logout();
    // if (response.status == 200) {
    //   _storage.deleteStore('token');
    //   Navigator.pushReplacementNamed(context, LoginScreen.id);
    // }
  }
}
