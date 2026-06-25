import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget settingBox(String name, {String info = ""}) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 14),
    decoration: BoxDecoration(
      color: CupertinoColors.white,
      border: Border.all(color: CupertinoColors.systemGrey6),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name, style: TextStyle(fontSize: 16)),
        Row(
          children: [
            Text(info, style: TextStyle(fontSize: 16, color: Colors.grey)),
            SizedBox(width: 6),
            Icon(Icons.chevron_right, size: 22, color: Colors.grey),
          ],
        ),
      ],
    ),
  );
}

Widget branch(String text) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Text(text, style: TextStyle(fontSize: 12, color: Colors.grey)),
  );
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: CupertinoColors.systemGrey6,
        body: Column(
          children: [
            //appbar
            Container(
              color: CupertinoColors.white,
              padding: EdgeInsets.symmetric(vertical: 7, horizontal: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "9:41",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight(500)),
                  ),
                  Row(
                    children: [
                      Icon(Icons.signal_cellular_alt, size: 16),
                      SizedBox(width: 4),
                      Icon(Icons.wifi, size: 16),
                      SizedBox(width: 4),
                      Icon(Icons.battery_full, size: 16),
                    ],
                  ),
                ],
              ),
            ),
            //head
            Container(
              color: CupertinoColors.white,
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.chevron_left, size: 26),
                  Expanded(
                    child: Text(
                      "Settings",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight(600),
                      ),
                    ),
                  ),
                  SizedBox(width: 26),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  branch("MY ACCOUNT"),
                  settingBox("Name", info: "Sarah Jonas"),
                  settingBox("Username", info: "sarah_jonas123"),
                  settingBox("Birthday", info: "August 1,1990"),
                  settingBox("Mobile Number", info: "+14567893245"),
                  settingBox("Email"),
                  settingBox("Password"),
                  branch("APP SETTINGS"),
                  settingBox("Appearance", info: "Light"),
                  settingBox("Accessibility"),
                  settingBox("Language", info: "English, UK"),
                  settingBox("Text &"),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
