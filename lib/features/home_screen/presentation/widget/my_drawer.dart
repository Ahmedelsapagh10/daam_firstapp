import 'dart:developer';

import 'package:first_project/features/main_screen/cubit/cubit.dart';
import 'package:first_project/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/localstorage/local_storage.dart';

class MyDrawer extends StatefulWidget {
  const new({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  void initState() {
    getNameAndEmail();
    super.initState();
  }

  String? name;
  String? email;
  void getNameAndEmail() async {
    name = await LocalStorage().getName();
    email = await LocalStorage().getEmail();
    log('name $name email $email');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            ListTile(
              title: Text(
                name ?? 'Guest',

                style: TextStyle(fontWeight: FontWeight.w500),
              ),

              subtitle: Text(email ?? 'xyz@gmail.com'),
              contentPadding: EdgeInsets.all(8),
              leading: CircleAvatar(child: Icon(Icons.person)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Divider(),
            ),

            ListTile(
              title: Text('Home'),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              onTap: () {
                context.read<MainCubit>().onTapToNavProfile(0, context);
              },
              leading: Icon(Icons.home),
            ),
            ListTile(
              title: Text('Profile'),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              onTap: () {
                context.read<MainCubit>().onTapToNavProfile(1, context);
              },
              leading: Icon(Icons.person),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Divider(),
            ),
            ListTile(
              title: Text('Log out'),
              onTap: () async {
                context.read<MainCubit>().logout(context);
              },
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              textColor: Colors.blue,
              leading: Icon(Icons.logout, color: Colors.blue),
            ),
            ListTile(
              title: Text('Delete Account'),
              onTap: () {
                context.read<MainCubit>().deleteAccount(context);
              },
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              textColor: Colors.red,
              leading: Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
