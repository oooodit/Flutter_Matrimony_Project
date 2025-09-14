import 'package:flutter/material.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "About Us",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(  // allow scrolling if content is long
        child: Column(
          children: [
            SizedBox(height: 100),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(left: 40),
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(4)),
                  ),
                  child: Text(
                    "Meet Out Team",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.only(left: 20, top: 5, bottom: 5),
              margin: EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.indigo),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: Column(
                children: [
                  Row(children: [
                    Expanded(
                      child: Text(
                        "Developed by :    Darshan Dave(24030501011)",
                        softWrap: true,
                      ),
                    ),
                  ]),
                  Row(children: [
                    Expanded(
                      child: Text(
                        "Mentored by :      Prof.Rajkumar Gondaliya, School of Computer Science",
                        softWrap: true,
                      ),
                    ),
                  ]),
                  Row(children: [
                    Expanded(
                      child: Text(
                        "Explored by :       ASWDC, School of Computer Science",
                        softWrap: true,
                      ),
                    ),
                  ]),
                  Row(children: [
                    Expanded(
                      child: Text(
                        "Eulogized by :     Darshan University, Rajkot, Gujrat - INDIA",
                        softWrap: true,
                      ),
                    ),
                  ]),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(left: 40),
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(4)),
                  ),
                  child: Text(
                    "Contact Us",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.only(left: 20, top: 5, bottom: 5),
              margin: EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.indigo),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.local_post_office, color: Colors.indigo),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text("aswdc@darshan.ac.in", softWrap: true),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.phone, color: Colors.indigo),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text("+91-9727747317", softWrap: true),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.ac_unit, color: Colors.indigo),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text("www.darshan.ac.in", softWrap: true),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.only(left: 20, top: 5, bottom: 5),
              margin: EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.indigo),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.share, color: Colors.indigo),
                      SizedBox(width: 5),
                      Expanded(child: Text("Share App", softWrap: true)),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.more_horiz, color: Colors.indigo),
                      SizedBox(width: 5),
                      Expanded(child: Text("More Apps", softWrap: true)),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.ac_unit, color: Colors.indigo),
                      SizedBox(width: 5),
                      Expanded(child: Text("www.darshan.ac.in", softWrap: true)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
