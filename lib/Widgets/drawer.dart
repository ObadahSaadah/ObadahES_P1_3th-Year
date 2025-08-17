import 'package:flutter/material.dart';

class DrawerApp extends StatefulWidget {
  DrawerApp({required this.selectedIndex});

  int selectedIndex;
  // final Function(int, [String?]) onItemSelected;

  @override
  State<DrawerApp> createState() => _DrawerAppState();
}

class _DrawerAppState extends State<DrawerApp> {
  void onItemTapped(int index, [String? route]) {
    if (widget.selectedIndex == index) return;
    setState(() => widget.selectedIndex = index);
    if (route != null) {
      Navigator.pushReplacementNamed(context, route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      width: 250,
      child: ListView(
        children: [
          buildDrawerHeader(),
          buildDrawerItem(
            icon: Icons.home,
            text: "Home",
            index: 0,
            // route: HomePage.id,
          ),
          buildDrawerItem(
            icon: Icons.account_circle_rounded,
            text: "Profile",
            index: 1,
            // route: ProfilePage.id
          ),
          Divider(thickness: 0.5),
          buildDrawerItem(
            icon: Icons.supervised_user_circle_rounded,
            text: "Users",
            index: 2,
            // route: UsersPage.id
          ),
          Divider(thickness: 0.5),
          buildDrawerItem(
            icon: Icons.settings,
            text: "Settings",
            index: 3,
            // route: SettingsPage.id
          ),
          buildDrawerItem(
            icon: Icons.help,
            text: "Help?",
            index: 4,
            // route: HelpPage.id,
          ),
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
              // Navigator.pushReplacementNamed(
              // context,
              // LoginPage.id,
              // );
            },
            child: Card(
              color: Colors.white,
              elevation: 10,
              child: ListTile(
                minTileHeight: 60,
                leading: Icon(
                  Icons.output,
                  color: Colors.red,
                ),
                title: Text(
                  "Log Out",
                  style: TextStyle(color: Colors.red),
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDrawerHeader() {
    return DrawerHeader(
      decoration: BoxDecoration(
        color: Colors.green,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 45,
            backgroundImage: AssetImage("assets/g.png"),
          ),
          SizedBox(height: 10),
          Text(
            "Obadah",
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget buildDrawerItem(
      {required IconData icon,
      required String text,
      required int index,
      String? route}) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(text, style: TextStyle(color: Colors.black)),
      selected: widget.selectedIndex == index,
      selectedTileColor: Colors.blue[100],
      onTap: () {
        Navigator.pop(context);
        onItemTapped(index, route);
      },
    );
  }
}
