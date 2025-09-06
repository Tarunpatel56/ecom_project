import 'package:ecom/checkout/Check_out.dart';
import 'package:ecom/checkout/shoping_bag.dart';
import 'package:flutter/material.dart';
import 'package:rate_in_stars/rate_in_stars.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int selectedIndex = 0;
  List page = [
    {"image": "assets/1.png"},
    {"image": "assets/2.png"},
    {"image": "assets/3.png"},
    {"image": "assets/4.png"},
    {"image": "assets/5.png"},
  ];
  List sizeList = [
    {"name": "6 UK"},
    {"name": "7 UK"},
    {"name": "8 UK"},
    {"name": "9 UK"},
    {"name": "10 UK"},
  ];
  List more = [
    {
      "image": "assets/7.png",
      "name": "NIke Sneakers",
      "discription": "Nike Air Jordan Retro 1 Low \nMystic Black",
      "price": "₹1,900",
    },
    {
      "image": "assets/8.png",
      "name": "NIke Sneakers",
      "discription": "Mid Peach Mocha Shoes For \nMan White Black Pink S...",
      "price": "₹1,900",
    },
    {
      "image": "assets/6.png",
      "name": "NIke Sneakers",
      "discription": "Nike Air Jordan Retro 1 Low \nMystic Black",
      "price": "₹1,900",
    },
    {
      "image": "assets/9.png",
      "name": "NIke Sneakers",
      "discription": "Nike Air Jordan Retro 1 Low \nMystic Black",
      "price": "₹1,900",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   icon: Icon(Icons.arrow_back),
        // ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CheckOut()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 235,
                width: double.infinity,
                child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  controller: ScrollController(),

                  padding: EdgeInsets.all(10.0),
                  itemCount: 5,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Row(
                          children: [Image.asset(page[index]["image"])],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "Size: ${sizeList[selectedIndex]['name']}",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),SizedBox(height: 5,),

              SizedBox(
                height: 35,
                width: double.infinity,

                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: selectedIndex == index
                              ? Colors.redAccent.shade200
                              : Colors.white,
                          border: Border.all(color: Colors.red),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(children: [Text(sizeList[index]["name"])]),
                        ),
                      ),
                    );
                  },
                ),
              ),SizedBox(height: 5,),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'NIke Sneakers',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),SizedBox(height: 5,),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text("Vision Alta Men’s Shoes Size (All Colours)"),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Align(
                    child: RatingStars(
                      editable: true,
                      rating: 4,
                      color: Colors.amber,
                      iconSize: 20,
                    ),
                  ),
                ],
              ),SizedBox(height: 5,),
              Row(
                children: [
                  Text(
                    "₹2,999",
                    style: TextStyle(decoration: TextDecoration.lineThrough),
                  ),
                  SizedBox(width: 5),
                  Text("₹1,500"),
                  SizedBox(width: 5),
                  Text("50% Off", style: TextStyle(color: Colors.red)),
                ],
              ),SizedBox(height: 5,),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "Product Details",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),SizedBox(height: 5,),
              Text(
                "Perhaps the most iconic sneaker of all-time, this original 'Chicago'? colorway is the cornerstone to any sneaker collection. Made famous in 1985 by Michael Jordan, the shoe has stood the test of time, becoming the most famous colorway of the Air Jordan 1. This 2015 release saw the ...More",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),SizedBox(height: 5,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.location_on),
                        label: Text(
                          "Nearest Store",
                          style: TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.lock),
                        label: Text("vip", style: TextStyle(fontSize: 10)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),

                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.check_circle_sharp),
                        label: Text(
                          "return policy",
                          style: TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Flexible(
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CheckOut(),
                                ),
                              );
                            },style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 119, 216),shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),),

                            child: Text(" Go to Cart",style: TextStyle(color: Colors.white,fontSize: 16),),
                          ),
                        ),
                        CircleAvatar(child: Icon(Icons.shopping_cart,color: Colors.white,),backgroundColor: const Color.fromARGB(255, 0, 119, 216) ,radius: 24,),
                      ],
                    ),
                  ),
                  Flexible(
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ShopingBag(),
                                ),
                              );
                            },style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 23, 214, 29),shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),),
                            child: Text(" Buy Now",style: TextStyle(color: Colors.white,fontSize: 16),),
                          ),
                        ),
                        CircleAvatar(child: Icon(Icons.touch_app_sharp,color: Colors.white,),backgroundColor: const Color.fromARGB(255, 23, 214, 29) ,radius: 24,),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                child: Card(
                  color: Colors.red.shade300,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Delivery in ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          "1 within Hour",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5,),
              Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    icon: Icon(Icons.remove_red_eye_outlined),
                    label: Text('View Similar'),
                  ),
                  Spacer(),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    icon: Icon(Icons.compare_arrows),
                    label: Text('Add to Compare'),
                  ),
                ],
              ),SizedBox(height: 5,),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "Similar To",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Row(
                // mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "242+ Iteams ",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Text('Sort'),
                      IconButton(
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
                        icon: Icon(Icons.sort_rounded),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Filter'),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.filter_alt),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 300,
                width: double.infinity,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Card(
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CartScreen(),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(more[index]["image"]),

                                  Text(
                                    more[index]["name"],

                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Text(
                                    more[index]["discription"],
                                    style: TextStyle(fontSize: 10),
                                  ),

                                  Text(more[index]["price"]),

                                  RatingStars(
                                    editable: true,
                                    rating: 4,
                                    color: Colors.amber,
                                    iconSize: 20,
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
              SizedBox(
                height: 300,
                width: double.infinity,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Card(
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CartScreen(),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(more[index]["image"]),

                                  Text(
                                    more[index]["name"],

                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Text(
                                    more[index]["discription"],
                                    style: TextStyle(fontSize: 10),
                                  ),

                                  Text(more[index]["price"]),

                                  RatingStars(
                                    editable: true,
                                    rating: 4,
                                    color: Colors.amber,
                                    iconSize: 20,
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
            ],
          ),
        ),
      ),
    );
  }
}
