import 'package:ecom/home_page/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List search = [
    {"text": "Red Dress"},
    {"text": "Sunglasses"},

    {"text": "Mustard Pants "},

    {"text": "80-s Skirt "},
    {"text": "Socks  "},
  ];
  List rec = [
    {"text": "Skirt"},
    {"text": "Accessories"},

    {"text": "Black T-Shirt "},

    {"text": "Jeans "},
    {"text": "White Shoes  "},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            children: [
              Row(
                spacing: 8,
                children: [
                  Text(
                    "Search",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 8,
                        ),
                        border: OutlineInputBorder(),
                        hintText: "Search",
                        suffixIcon: Icon(Icons.camera),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Search history",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.delete),
                ],
              ),
              GridView.builder(
                itemCount: search.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 2,
                ),
                itemBuilder: (context, index) {
                  return Expanded(
                    child: Card(
                      margin: EdgeInsets.all(8),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            search[index]["text"],
                            style: TextStyle(fontSize: 16),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ),
                    ),
                  );
                },
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Recommendations",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
              GridView.builder(
                itemCount: search.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 2,
                ),
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.all(8),
                    child: Center(
                      child: Text(
                        rec[index]["text"],
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  );
                },
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Discover",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
              AspectRatio(
                aspectRatio: 1.4,
                // height: MediaQuery.sizeOf(context).height * 0.25,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 8.0),

                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,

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
                        child: Column(
                          children: [
                            Container(
                              height: 120,
                              width: 120,
                              margin: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    "https://picsum.photos/200/300?random=${index + 100}",
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Text(
                              "Lorem ipsum \ndolor sit amet \nconsectetur.",
                              style: TextStyle(fontSize: 15),
                            ),
                            Text("\$125,00"),
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(width: 10),
                  itemCount: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
