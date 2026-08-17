import 'package:flutter/material.dart';
// import 'package:meditatr_new/components/box.dart';
// import 'package:meditatr_new/themes/color.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              // profile image
              const SizedBox(height: 100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
        
              // name
              Text(
                "Jane Doe",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
              ),
        
              const SizedBox(height: 20),
        
              // invite friends banner
              Container(
                height: 100,
                width: 375,
        
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: AssetImage('lib/images/mountain.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Invite friends.",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6,),
                          Text.rich(
                            TextSpan(
                              text:
                                  "Invite your friends to join and meditate \ntogether to get ",
                                  children: <TextSpan>[
                                    TextSpan(text: "free premium.", style: TextStyle(fontWeight: FontWeight.bold)),
                                  ]
                            ),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    Icon(Icons.people_outline_sharp, size: 75, color: Colors.white,),
                    const SizedBox(width: 2,),
                  ],
                ),
              ),
              const SizedBox(height: 20,),
        
              // settings
              ListTile(
                onTap: () {},
                leading: Icon(Icons.favorite),
                title: Text("My Account"),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.person),
                title: Text("General Settings"),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.person),
                title: Text("Widget"),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.list),
                title: Text("Notifcation"),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.list),
                title: Text("Ratings"),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.list),
                title: Text("Premium"),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.list),
                title: Text("Log out"),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
              
              const SizedBox(height: 100,),

            ],
          ),
        ),
      ),
    );
  }
}
