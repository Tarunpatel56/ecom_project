import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with SingleTickerProviderStateMixin {
  late final TabController controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        // backgroundColor: Colors.red,
        title: TextField(
          showCursor: true,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            hint: Text("Search"),
            suffixIcon: Icon(Icons.search),
            // contentPadding: EdgeInsets.zero
          ),
        ),
      ),
      body: Column(
        children: [
          Text("not scroll"),
          TabBar(
            controller: controller,
            tabs: [
              Tab(text: "Home", icon: Icon(Icons.home)),
              Tab(text: "Cart",icon: Icon(Icons.shopping_cart),),
            ],
          ),

          Expanded(
            child: TabBarView(
              controller: controller,
              children: [
                Container(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemBuilder: (context, index) => Container(
                      height: 50,
                      color: index % 2 == 0 ? Colors.yellow : Colors.red,
                    ),
                  ),
                ),
                Container(color: const Color.fromARGB(255, 255, 0, 0)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
