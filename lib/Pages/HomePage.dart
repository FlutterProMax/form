import 'package:flutter/material.dart';
import 'package:form/Pages/ProfilePage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    get();
  }

  String nickname = "";
  String email = "";
  String phone = "";

  Future<void> get() async {
    final miya = await SharedPreferences.getInstance();

    setState(() {
      nickname = miya.getString("name") ?? "John";
      email = miya.getString("email") ?? "examples@gmail.com";
      phone = miya.getString("phone") ?? "+998900000000";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      appBar: AppBar(
        // chapda
        leading: IconButton(
          onPressed: (){}, 
          icon: Icon(Icons.sticky_note_2_outlined)
        ),
        
        // o'ngda
        actions: [
          IconButton(
            onPressed: (){}, 
            icon: Icon(Icons.notifications_active)
          ),
          IconButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage()
                  )
                );
              },
              icon: Icon(Icons.person_2)
          ),
        ],
        
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal.shade800,
        title: Text(
          "Welcome, $nickname"
        ),
        centerTitle: true,
      ),
    );
  }
}
