import 'package:ecom/accunt_profile/account_profile.dart';
import 'package:ecom/home_page/cart_screen.dart';
import 'package:ecom/home_page/home_screen1.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:rate_in_stars/rate_in_stars.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchcontroller = TextEditingController();

  List featured = [
    {"image": "assets/Component2.png", "name": "Beauty"},
    {"image": "assets/Component3.png", "name": "Fashion"},
    {"image": "assets/Component4.png", "name": "Kids"},
    {"image": "assets/Component5.png", "name": "Mans"},
    {"image": "assets/Component6.png", "name": "Womans"},
  ];
  List page = [
    {
      "image": "assets/image15.png",
      "name": "HRX by Hrithik Roshan",
      "discription": "Neque porro quisquam est qui \ndolorem ipsum quia",
      "price": "₹2499",
      "offprice": "₹4999",
      "discount": "50%Off",
    },
    {
      "image": "assets/Mask1.png",
      "name": "Women Printed Kurta",
      "discription": "Neque porro quisquam est qui \ndolorem ipsum quia",
      "price": "₹1500",
      "offprice": "₹4999",
      "discount": "50%Off",
    },
    {
      "image": "assets/Mask3.png",
      "name": "Philips BHH880/10",
      "discription":
          "Hair Straightening Brush With \nKeratin Infused Bristles (Black).",
      "price": "₹999",
      "offprice": "₹4999",
      "discount": "50%Off",
    },
    {
      "image": "assets/Mask2.png",
      "name": "TITAN Men Watch- 1806N",
      "discription":
          "This Titan watch in Black color is \nI wanted to buy for a long time",
      "price": "₹1500",
      "offprice": "₹4999",
      "discount": "50%Off",
    },
  ];
  List view = [
    {
      "image": "assets/g1.png",
      "name": "Mammon Women's \nHandbag\n(Set of 3, Beige)",
      "price": "₹750",
      "offprice": "₹1999",
      "discount": "60% off",
    },
    {
      "image": "assets/g2.png",
      "name": "Lakme Enrich Matte \nLipstick - Shade \nRM1(4.7gm)",
      "price": "₹950",
      "offprice": "₹1990",
      "discount": "60% off",
    },
    {
      "image": "assets/g3.png",
      "name": "Do Bhai Women \nWedges Sandal \n(Butterfly)",
      "price": "₹750",
      "offprice": "₹1499",
      "discount": "50%Off",
    },
    {
      "image": "assets/g4.png",
      "name": "Labbin White \nSneakers \nFor Men and Female",
      "price": "₹650",
      "offprice": "₹1250",
      "discount": "70%Off",
    },
    {
      "image": "assets/g5.png",
      "name": "IWC Schaffhausen \n2021 Pilot's Watch \n'SIHH 2019' 44mm",
      "price": "₹650",
      "offprice": "₹1599",
      "discount": "60% off",
    },
  ];
  String gender = 'popularity';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            ListTile(
              leading: CircleAvatar(),
              title: Text("name"),
              subtitle: Text("name"),
              trailing: Icon(Icons.more),
            ),
            Divider(),
          ],
        ),
      ),
      appBar: AppBar(
        // leading: IconButton(
        //   onPressed: () {},
        //   icon: Image.asset("Component1.png"),
        // ),
        title: Center(
          child: Image.asset('assets/logo2.png', alignment: Alignment.center),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AccountProfile()),
              );
            },
            icon: CircleAvatar(backgroundImage: AssetImage('assets/girl.png')),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: TextField(
                    controller: searchcontroller,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.search),
                      suffixIcon: Icon(Icons.mic),
                      hintText: 'Search any Product..',
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 2),
            Center(
              child: Row(
                //  mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("All Featured"),
                  Spacer(),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (context) {
                              String selected = "relevance";
                              return Column(
                                children: [
                                  RadioListTile(
                                    title: Text("Relevance"),
                                    value: "Relevance",
                                    groupValue: selected,
                                    onChanged: (value) {
                                      setState(() {
                                        selected = "Relevance";
                                      });
                                    },
                                  ),
                                  RadioListTile(
                                    title: Text("Popularity"),
                                    value: "Popularity",
                                    groupValue: selected,
                                    onChanged: (value) {
                                      setState(() {
                                        selected = "Popularity";
                                      });
                                    },
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        label: Text('Sort'),
                        iconAlignment: IconAlignment.end,
                        icon: Icon(Icons.sort_rounded),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: () {},
                        label: Text("Fliter"),
                        icon: Icon(Icons.filter_alt),
                        iconAlignment: IconAlignment.end,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _buildFeaturesWidget,

            Stack(
              children: [
                Image.asset('assets/Rectangle48.png', fit: BoxFit.cover),

                Container(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(padding: EdgeInsetsGeometry.all(8.0)),
                        Text(
                          '50-40% OFF',
                          style: TextStyle(color: Colors.white, fontSize: 30),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Now in (product)',
                          style: TextStyle(fontSize: 15, color: Colors.white),
                          textAlign: TextAlign.left,
                        ),
                        Text(
                          'All colours',
                          style: TextStyle(fontSize: 15, color: Colors.white),
                          textAlign: TextAlign.start,
                        ),
                        SizedBox(height: 5),
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeScreen1(),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                              side: BorderSide(color: Colors.white),
                            ),
                            side: BorderSide(color: Colors.white),
                          ),
                          label: Text(
                            'Shop Now',
                            style: TextStyle(color: Colors.white),
                          ),
                          icon: Icon(Icons.arrow_forward, color: Colors.white),
                          iconAlignment: IconAlignment.end,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Stack(
              children: [
                Container(
                  width: 343,
                  // height: 60,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    title: Text(
                      'Deal of the Day',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: Row(
                      spacing: 5,
                      children: [
                        Icon(Icons.punch_clock, color: Colors.white),
                        Text(
                          '22h 55m 20s reamaining',
                          style: TextStyle(fontSize: 10, color: Colors.white),
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),

                    trailing: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomeScreen1(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        iconColor: Colors.white,

                        side: BorderSide(color: Colors.white),
                        elevation: 5,
                      ),
                      icon: Icon(Icons.arrow_forward),
                      iconAlignment: IconAlignment.end,
                      label: Text(
                        'View all',
                        textAlign: TextAlign.end,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 5),

            SizedBox(
              height: 300,
              width: double.infinity,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Card(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CartScreen()),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(page[index]["image"]),

                                Text(
                                  page[index]['name'],

                                  style: TextStyle(fontSize: 15),
                                ),
                                Text(
                                  page[index]['discription'],
                                  style: TextStyle(fontSize: 10),
                                ),

                                Text(page[index]["price"]),
                                Row(
                                  children: [
                                    Text(
                                      page[index]["offprice"],
                                      style: TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                    Text(
                                      page[index]["discount"],
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ],
                                ),
                                RatingStars(
                                  editable: true,
                                  rating: 4,
                                  color: Colors.amber,
                                  iconSize: 32,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(width: 8),
              ),
            ),

            Card(
              child: ListTile(
                leading: Image.asset("assets/Rectangle56.png"),
                title: Text("Special Offers"),
                subtitle: Text(
                  "We make sure you get the offer you need at best prices",
                ),
              ),
            ),

            Stack(
              children: [
                Image.asset('assets/54.png', alignment: Alignment.centerLeft),
                Image.asset('assets/23.png', alignment: Alignment.centerLeft),
                SizedBox(height: 20),

                Container(
                  width: 343,
                  height: 172,

                  child: Row(
                    children: [
                      SizedBox(width: 15),

                      Image.asset(
                        'assets/55.png',
                        alignment: Alignment.centerLeft,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Center(
                            child: Text(
                              'Flat and Heels',
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Stand a chance to get rewarded',
                            style: TextStyle(fontSize: 10),
                          ),
                          SizedBox(height: 14),
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CartScreen(),
                                ),
                              );
                            },
                            label: Text('Visit now'),
                            icon: Icon(Icons.arrow_forward),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.all(10),
              // color: Colors.red,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Trending Products",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.calendar_month, color: Colors.white),
                      Text(
                        "Last Date 29/02/22",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(width: 30),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeScreen1(),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.white),
                          ),
                          label: Text(
                            "View all",
                            style: TextStyle(color: Colors.white),
                          ),
                          icon: Icon(Icons.arrow_forward, color: Colors.white),
                          iconAlignment: IconAlignment.end,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Column(mainAxisAlignment: MainAxisAlignment.start,
            //   children: [
            //     Text("Trending Products")
            //     ,Row(
            //       children: [
            //         Icon(Icons.calendar_month),
            //         Text("Last Date 29/02/22"),
            //         Spacer(),
            //         OutlinedButton.icon(onPressed: (){}, label: Text("View all"),icon: Icon(Icons.arrow_forward),)
            //       ],
            //     )
            //   ],
            // ),
            SizedBox(height: 5),

            SizedBox(
              height: 300,
              width: double.infinity,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: 5,
                separatorBuilder: (context, index) => SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.white,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CartScreen()),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(view[index]["image"]),

                                Text(
                                  view[index]["name"],

                                  style: TextStyle(fontSize: 15),
                                ),

                                Text(view[index]["price"]),
                                Row(
                                  children: [
                                    Text(
                                      view[index]["offprice"],
                                      style: TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                    Text(
                                      view[index]["discount"],
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ],
                                ),
                                RatingStars(
                                  editable: true,
                                  rating: 4,
                                  color: Colors.amber,
                                  iconSize: 32,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Card(child: Image.asset('assets/image10.png')),
            Card(
              child: Container(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          "New Arrivals ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Text("Summer’ 25 Collections"),
                          ),
                          Spacer(),
                          ElevatedButton.icon(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              iconColor: Colors.white,
                              backgroundColor: Colors.red,
                            ),
                            label: Text(
                              "View all",
                              style: TextStyle(color: Colors.white),
                            ),
                            icon: Icon(Icons.arrow_forward),
                            iconAlignment: IconAlignment.end,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'Sponserd',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Card(child: Image.asset('assets/image12.png')),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'up to 50% Off',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            RatingStars(
              editable: true,
              rating: 4,
              color: Colors.amber,
              iconSize: 32,
            ),
          ],
        ),
      ),
    );
  }

  Widget get _buildFeaturesWidget => SizedBox(
    height: 120,
    width: double.infinity,
    child: LayoutBuilder(
      builder: (context, con) {
        double avatarRadius = con.maxHeight * 0.25; // example use
        double textFontSize = con.maxWidth * 0.15;

        return ListView.separated(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: featured.length,
          separatorBuilder: (context, index) => SizedBox(width: 8),
          itemBuilder: (context, index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: avatarRadius,
                  backgroundImage: NetworkImage(
                    "https://picsum.photos/200/300?random=${index + 50}",
                  ),
                ),
                Text(featured[index]['name']),
              ],
            );
          },
        );
      },
    ),
  );
}
