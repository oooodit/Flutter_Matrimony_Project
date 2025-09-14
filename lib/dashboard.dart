import 'package:flutter/material.dart';
import 'package:matrimony_appication/about.dart';
import 'package:matrimony_appication/userlist.dart';

import 'adduser.dart';
import 'favorite.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("Matrimonial",
          style: TextStyle(
            color: Colors.white
          ),),
      ),

      body:GridView.count(
        crossAxisSpacing: 12,
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        children: [
          dashboardbutton(context,img: "assets/images/profile.png", title: "Add User", screen: RegistrationScreen()),
          dashboardbutton(context,img: "assets/images/customers.png",title: "User List", screen: UserList()),
          dashboardbutton(context,img: "assets/images/heart.png",title: "Favorite User", screen: UserList(fromFav: true,)),
          dashboardbutton(context,img: "assets/images/registration.png", title: "About Us", screen: About())
        ],
      )

    );
  }

  Widget dashboardbutton(context,{required img, required title, required screen})
  {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(16),
        height: 150,
        width: 150,
        child: Card(
          clipBehavior: Clip.hardEdge,
          elevation: 10,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50)
          ),
          child: InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) =>  screen,));
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(img,
                height: 70,
                width: 70,),
                Text(title)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
