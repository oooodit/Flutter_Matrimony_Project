import 'package:flutter/material.dart';
import 'package:matrimony_appication/dbHelper.dart';
import 'package:matrimony_appication/user.dart';

class Insertuser extends StatefulWidget {
  const Insertuser({super.key});

  @override
  State<Insertuser> createState() => _InsertuserState();
}

class _InsertuserState extends State<Insertuser> {
  int usercount = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ElevatedButton(onPressed: () async {
            User user = User();
            user.FirstName = "darshan";
            user.LastName = "Dave";
            user.Email = "darshan@gamil.com";
            user.Mobile = "9876543210";
            user.City = "rajkot";
            user.Password = "";
            user.Hobbies = "";
            user.Gender = "Male";
            user.DOB = DateTime.now().toIso8601String();

            DBHelper db = DBHelper();
            usercount = await db.insertUser(user);
            setState(() {

            });
          }, child: Text("insert user")),
          Text("Count = $usercount"),
        ],
      ),
    );
  }
}
