import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dbHelper.dart';
import 'user.dart';

class RegistrationScreen extends StatefulWidget {
  User? user;

  RegistrationScreen({this.user});

  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String gender = "Male";

  List<String> selectedHobbies = [];

  List<String> hobbyList = ["Reading", "Sports", "Travel","TimePass","coding"];

  DateTime selectedDOB = DateTime.now();

  @override
  void initState() {
    super.initState();
    setUserData();
    dobController.text = DateFormat("dd/MM/yyyy").format(selectedDOB);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Registration", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(4),
          children: [
            EditTextWidget(
              txtcontroller: firstNameController,
              hint: "Enter First Name",
              keyboardType: TextInputType.name,
              validator: (value)
              {
                if (value == null || value.isEmpty)
                {
                  return "First Name is required";
                }
                else if (value.length < 3)
                {
                  return "First Name must be at least 3 characters";
                }
                else if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value))
                {
                  return "Only letters are allowed";
                }
                return null;
              },
            ),

            EditTextWidget(
              txtcontroller: lastNameController,
              hint: "Enter Last Name",
              keyboardType: TextInputType.name,
              validator: (value) {
                if (value == null || value.isEmpty)
                {
                  return "Last Name is required";
                }
                else if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value))
                {
                  return "Only letters are allowed";
                }
                return null;
              },
            ),

            EditTextWidget(
              txtcontroller: emailController,
              hint: "Enter Email",
              keyboardType: TextInputType.emailAddress,
              validator: (value)
              {
                if (value == null || value.isEmpty)
                {
                  return "Email is required";
                }
                else if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value))
                {
                  return "Enter a valid Email";
                }
                return null;
              },
            ),

            EditTextWidget(
              txtcontroller: mobileController,
              hint: "Enter Mobile",
              keyboardType: TextInputType.number,
              validator: (value)
              {
                if (value == null || value.isEmpty)
                {
                  return "Mobile number is required";
                }
                else if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value))
                {
                  return 'Mobile number must be 10 digits starting with 6-9';
                }
                return null;
              },
            ),

            EditTextWidget(
              txtcontroller: cityController,
              hint: "Enter City",
              keyboardType: TextInputType.name,
              validator: (value)
              {
                if (value == null || value.isEmpty)
                {
                  return "City is required";
                }
                else if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value))
                {
                  return "Only letters are allowed";
                }
                return null;
              },
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                onTap: () async {
                  selectedDOB = await showDatePicker(
                    context: context,
                    initialDate: selectedDOB,
                    firstDate: DateTime(1925),
                    lastDate: DateTime.now(),
                  ) ??
                      DateTime.now();
                  dobController.text =
                      DateFormat("dd/MM/yyyy").format(selectedDOB);
                  setState(() {});
                },
                readOnly: true,
                controller: dobController,
                validator: (value)
                {
                  if (value == null || value.isEmpty)
                  {
                    return "Date of Birth is required";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Select Date of Birth",
                  suffixIcon: Icon(Icons.calendar_month),
                ),
              ),
            ),

            EditTextWidget(
              txtcontroller: passwordController,
              hint: "Enter password",
              isPassword: true,
              validator: (value)
              {
                if (value == null || value.isEmpty)
                {
                  return "Password is required";
                }
                else if (value.length < 6)
                {
                  return "Password must be at least 6 characters";
                }
                else if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*?&]+$').hasMatch(value))
                {
                  return "Password must contain letters and numbers";
                }
                return null;
              },
            ),

            Text(
              "Select Gender",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            RadioListTile(
              title: Text("Male"),
              secondary: Icon(Icons.male),
              value: "Male",
              groupValue: gender,
              onChanged: (value) {
                gender = value!;
                setState(() {});
              },
            ),
            RadioListTile(
              title: Text("Female"),
              secondary: Icon(Icons.female),
              value: "Female",
              groupValue: gender,
              onChanged: (value) {
                gender = value!;
                setState(() {});
              },
            ),

            Text(
              "Hobbies:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: hobbyList
                  .map(
                    (hobby) => CheckboxListTile(
                  title: Text(hobby),
                  controlAffinity: ListTileControlAffinity.leading,
                  value: selectedHobbies.contains(hobby),
                  onChanged: (value) {
                    setState(() {
                      if (value!)
                      {
                        selectedHobbies.add(hobby);
                      }
                      else
                      {
                        selectedHobbies.remove(hobby);
                      }
                    }
                    );
                  },
                ),
              )
                  .toList(),
            ),
            if (selectedHobbies.isEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 4),
                child: Text(
                  "Please select at least one hobby",
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() && selectedHobbies.isNotEmpty)
                    {
                      insertUser();
                    }
                    else if (selectedHobbies.isEmpty)
                    {
                      setState(() {});
                    }
                  },
                  child: Text("Submit"),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.all(25),
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.green,
                  ),
                ),
                SizedBox(width: 24),
                ElevatedButton(
                  onPressed: () {
                    clear();
                    setState(() {});
                  },
                  child: Text("Clear"),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.all(25),
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }


  Widget EditTextWidget({
    txtcontroller,
    hint,
    isPassword = false,
    keyboardType,
    FormFieldValidator<String>? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: TextFormField(
        keyboardType: keyboardType,
        obscureText: isPassword,
        controller: txtcontroller,
        validator: validator,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          labelText: hint,
        ),
      ),
    );
  }

  void clear() {
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    mobileController.clear();
    selectedDOB = DateTime.now();
    cityController.clear();
    passwordController.clear();
    selectedHobbies.clear();
  }

  void setUserData() {
    if (widget.user != null) {
      firstNameController.text = widget.user!.FirstName;
      lastNameController.text = widget.user!.LastName;
      emailController.text = widget.user!.Email;
      mobileController.text = widget.user!.Mobile;
      cityController.text = widget.user!.City;
      passwordController.text = widget.user!.Password;
      selectedHobbies = List<String>.from(jsonDecode(widget.user!.Hobbies));
      selectedDOB = DateTime.parse(widget.user!.DOB);
      gender = widget.user!.Gender;
    }
  }

  Future<void> insertUser() async {
    DBHelper db = DBHelper();
    User user = User();
    user.FirstName = firstNameController.text;
    user.LastName = lastNameController.text;
    user.Email = emailController.text;
    user.Hobbies = jsonEncode(selectedHobbies);
    user.Gender = gender;
    user.City = cityController.text;
    user.Password = passwordController.text;
    user.DOB = selectedDOB.toIso8601String();
    user.Mobile = mobileController.text;

    if (widget.user == null) {
      db.insertUser(user).then((value) {
        if (value != 0) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Data add successfully!!!")));
          clear();
          setState(() {});
        }
      });
    } else {
      user.UserID = widget.user!.UserID;
      user.isFavourite = widget.user!.isFavourite;
      db.updateUser(user).then((value) {
        if (value != 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Data Update successfully!!!")),
          );
          clear();
          Navigator.pop(context);
        }
      });
    }
  }
}
