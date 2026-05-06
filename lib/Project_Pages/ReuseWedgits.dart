import 'package:flutter/material.dart';

class CustomWedgits extends StatelessWidget implements PreferredSizeWidget {
  const CustomWedgits({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text("Medicine Finder" ,
          style: TextStyle(
              color: Colors.white)),
      backgroundColor: Colors.indigo,

    );
  }


  // TODO: implement preferredSize
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  
}