import 'package:ecom/home_page/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';

class MyOrder extends StatefulWidget {
  const MyOrder({super.key});

  @override
  State<MyOrder> createState() => _MyOrderState();
}

class _MyOrderState extends State<MyOrder> {
  final TextEditingController searchcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Order"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart_rounded)),
        ],
      ),
      body: Column(
        children: [
          Card(
            child: Row(
              spacing: 10,
              children: [
                Expanded(
                  child: TextField(
                    controller: searchcontroller,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hint: Text(
                        "Search Your order here",
                        style: TextStyle(fontSize: 15),
                      ),
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.filter),
                  label: Text(
                    "filters",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.vertical,
              itemCount: 20,
              shrinkWrap: true,
              separatorBuilder: (context, index) => SizedBox(),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CartScreen()),
                    );
                  },
                  child: Column(
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                height: 80,
                                width: 80,
                                // margin: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://picsum.photos/200/300?random=${index + 100}",
                                    ),
                                  ),
                                ),
                              ),

                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Delivered on Jun 07"),
                                  Text(
                                    'Lorem ipsum dolor sit amet, \n consectetur adipiscing elit. ',
                                  ),
                                  RatingStars(
                                    onValueChanged: (v) {},

                                    value: 4,

                                    starCount: 5,
                                    starSize: 20,

                                    starColor: Colors.amber,
                                  ),
                                  Text("Write a Review"),
                                ],
                              ),
                              Icon(Icons.arrow_forward_ios),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
