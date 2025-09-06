import 'package:ecom/home_page/cart_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  final TextEditingController searchcontroller = TextEditingController();
  double value = 3.5;
  List view = [
    {
      "image": "assets/unsplash1.png",
      "Name": "Black Winter...",
      "discription": "Autumn And Winter Casual\ncotton-padded jacket...",
      "price": "₹499",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un2.png",
      "Name": "Black Dress",
      "discription": "Solid Black Dress for Women,\nSexy Chain Shorts Ladi...",
      "price": "₹2,000",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un3.png",
      "Name": "Pink Embroide...",
      "discription": "EARTHEN Rose Pink\nEmbroidered Tiered Max...",
      "price": "₹1,900",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un4.png",
      "Name": "Flare Dress",
      "discription":
          "Antheaa Black & Rust Orange\nFloral Print Tiered Midi F...",
      "price": "₹1,990",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un5.png",
      "Name": "denim dress",
      "discription": "Blue cotton denim dress\nLook 2 Printed cotton dr...",
      "price": "₹999",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un6.png",
      "Name": "Jordan Stay",
      "discription":
          "The classic Air Jordan 12 to\ncreate a shoe that's fres...",
      "price": "₹4,999",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un7.png",
      "Name": "Realme 7 ",
      "discription": "6 GB RAM | 64 GB ROM | \nExpandable Upto 256...",
      "price": "₹3,499",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un8.png",
      "Name": "Sony PS4",
      "discription": "Sony PS4 Console, 1TB Slim \nwith 3 Games: Gran Turis...",
      "price": "₹1,999",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un9.png",
      "Name": "Black Jacket 12...",
      "discription":
          "This warm and comfortable \njacket is great for learni...",
      "price": "₹2,999",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un10.png",
      "Name": "D7200 Digital C...",
      "discription": "D7200 Digital Camera \n(Nikon) In New Area...",
      "price": "₹26,999",
      "ratingstar": "ratingstar",
    },
    {
      "image": "assets/un11.png",
      "Name": "men’s & boys s...",
      "discription": "George Walker Derby Brown \nFormal Shoes",
      "price": "₹999",
      "ratingstar": "ratingstar",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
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
            onPressed: () {},
            icon: CircleAvatar(backgroundImage: AssetImage('assets/girl.png')),
          ),
        ],
      ),
      body: Column(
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
              // mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "52,082+ Iteams ",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,fontFamily: 'Schyler'),
                ),
                Spacer(),
                Row(
                  children: [
                    TextButton.icon(onPressed: (){}, label: Text('Sort'),iconAlignment: IconAlignment.end, icon: Icon(Icons.sort_rounded))
                  ],
                ),
                Row(
                  children: [
                    TextButton.icon(onPressed: (){}, label: Text("Fliter"),icon: Icon(Icons.filter_alt),iconAlignment: IconAlignment.end)

                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Get screen width
                double screenWidth = constraints.maxWidth;

                // Dynamic column count
                int crossAxisCount = screenWidth > 900
                    ? 5
                    : screenWidth > 600
                    ? 3
                    : 2;

                // Adjust sizes
                double imageHeight = screenWidth * 0.2;
                double fontSize = screenWidth * 0.03;
                double priceFontSize = screenWidth * 0.035;

                double screenHeight = constraints.maxHeight;

                double itemWidth = screenWidth / crossAxisCount;

                double itemHeight = screenHeight * 0.4;

                return GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: itemWidth / itemHeight,
                  ),
                  padding: EdgeInsets.all(10.0),
                  itemCount: view.length,
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CartScreen()),
                        );
                      },
                      child: Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Image.asset(
                                view[index]["image"],
                                height: imageHeight,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(height: 8),
                              Text(
                                view[index]["Name"],
                                style: TextStyle(
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4),
                              Text(
                                view[index]["discription"],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: fontSize * 0.9),
                              ),
                              SizedBox(height: 4),
                              Text(
                                view[index]["price"],
                                style: TextStyle(
                                  fontSize: priceFontSize,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              RatingStars(
                                axis: Axis.horizontal,
                                value: value,
                                onValueChanged: (v) {
                                  setState(() {
                                    value = v;
                                  });
                                },
                                starCount: 5,
                                starSize: 14,
                                valueLabelColor: const Color(0xff9b9b9b),
                                valueLabelTextStyle: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 12.0,
                                ),
                                valueLabelRadius: 10,
                                maxValue: 5,
                                starSpacing: 2,
                                maxValueVisibility: true,
                                valueLabelVisibility: true,
                                animationDuration: Duration(milliseconds: 1000),
                                valueLabelPadding: const EdgeInsets.symmetric(
                                  vertical: 1,
                                  horizontal: 8,
                                ),
                                valueLabelMargin: const EdgeInsets.only(
                                  right: 8,
                                ),
                                starOffColor: const Color(0xffe7e8ea),
                                starColor: Colors.yellow,
                                angle: 12,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
    _navitageToHome(context) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CartScreen()),
      );
    }
  }
}
