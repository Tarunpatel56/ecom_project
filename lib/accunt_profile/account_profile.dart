import 'package:ecom/My%20order/My_order.dart';
import 'package:ecom/login/login_page.dart';
import 'package:ecom/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class AccountProfile extends StatefulWidget {
  const AccountProfile({super.key});

  @override
  State<AccountProfile> createState() => _AccountProfileState();
}

class _AccountProfileState extends State<AccountProfile> {
  List feature = [
    {
      "icons": Icons.add_box_outlined,
      "name": "Orders",
      "icon": Icons.arrow_forward_ios,
    },
    {
      "icons": Icons.favorite,
      "name": "Wishlist",
      "icon": Icons.arrow_forward_ios_outlined,
    },

    {
      "icons": Icons.account_box,
      "name": "Coupons",
      "icon": Icons.arrow_forward_ios,
    },

    {
      "icons": Icons.headphones_outlined,
      "name": "Help Center",
      "icon": Icons.arrow_forward_ios,
    },
  ];
  List iteam = [
    {
      "icons": Icons.star,
      "tittle": " Stylish Plus",
      "icon": Icons.arrow_forward_ios,
    },
    {
      "icons": Icons.person,
      "tittle": " Edit Profile",
      "icon": Icons.arrow_forward_ios,
    },
    {
      "icons": Icons.wallet,
      "tittle": "Saved Credit / Debit & Gift Card",
      "icon": Icons.arrow_forward_ios,
    },
    {
      "icons": Icons.translate,
      "tittle": " Select Language",
      "icon": Icons.arrow_forward_ios,
    },
    {
      "icons": Icons.notification_add,
      "tittle": "Notification Settings",
      "icon": Icons.arrow_forward_ios,
    },
    {
      "icons": Icons.lock_reset,
      "tittle": "Privacy Center",
      "icon": Icons.arrow_forward_ios,
    },
  ];
  List active = [
    {
      "icons": HeroIcons.pencil_square,
      "tittle": "Reviews",
      "icon": Icons.arrow_forward_ios,
    },
    {
      "icons": HeroIcons.chat_bubble_left,
      "tittle": "Questions & Answers",
      "icon": Icons.arrow_forward_ios,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              "https://picsum.photos/200/300?random",
            ),
          ),
        ),
        title: Text("Hello , Tarun"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
          IconButton(onPressed: () {}, icon: Icon(Icons.notification_add)),
          TextButton.icon(
            onPressed: () {},
            icon: Icon(Icons.translate),
            label: Text("EN"),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              GridView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,

                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Number of columns
                  childAspectRatio: 3,
                ),
                itemCount: feature.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: InkWell(
                      onTap: () {
                        final String type = feature[index]["name"];
                        print(type);
                        switch (type.toLowerCase()) {
                          case 'orders':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyOrder(),
                              ),
                            );
                            break;
                          case 'wishlist':
                            break;
                          case 'Oreder':
                            break;
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          child: Row(
                            children: [
                              Icon(feature[index]["icons"]),
                              SizedBox(width: 8),
                              Expanded(child: Text(feature[index]["name"])),
                              Icon(feature[index]["icon"]),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "Account Settings",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              ListView.separated(
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      ListTile(
                        onTap: () {
                          final String type = iteam[index]["tittle"];
                          print(type);

                          switch (type.toLowerCase().replaceAll(" ", "")) {
                            case 'editprofile':
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Profile(),
                                ),
                              );
                              break;
                            case 'stylish plus':
                              break;
                            case 'select language':
                              break;
                            default:
                              print(type.toLowerCase());
                              break;
                          }
                        },
                        leading: Icon(iteam[index]["icons"]),
                        title: Text(iteam[index]["tittle"]),
                        trailing: Icon(iteam[index]["icon"]),
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 5),
                itemCount: iteam.length,
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "My Activity",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: active.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      ListTile(
                        leading: Icon(active[index]["icons"]),
                        title: Text(active[index]["tittle"]),
                        trailing: Icon(active[index]["icon"]),
                      ),
                    ],
                  );
                },
              ),

              SizedBox(
                width: 300,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: Text("Log Out"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
