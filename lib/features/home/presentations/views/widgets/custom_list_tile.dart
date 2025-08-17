import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final IconData? icon;
  final String? screen;
  const CustomListTile({super.key, required this.title, this.icon,  this.screen});

  @override
  Widget build(BuildContext context) {
    return  ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: (){
        if(screen!='/') {
          Navigator.pushNamed(context, screen!);
        } else if(screen!=null) {
          Navigator.pushNamed(context, screen!);
        } },
    );
  }
}
