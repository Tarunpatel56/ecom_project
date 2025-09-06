import 'package:flutter/material.dart';

class ShopingBag extends StatefulWidget {
  const ShopingBag({super.key});

  @override
  State<ShopingBag> createState() => _ShopingBagState();
}

class _ShopingBagState extends State<ShopingBag> {
  String size = "xl";
  num qty = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping Bag"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.favorite_border)),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card( color: Colors.white,
                child: 
                Row(
                  children: [
                    Container(
                      child: Image.network(
                        "https://picsum.photos/200/300?random=",
                        height: 120,
                        width: 120,
                      ),
                    ),
                
                    Column(
                      children: [
                        Text("Women’s Casual Wear", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
                        Text(
                          "Checked Single-Breasted \nBlazer",
                          style: TextStyle(fontSize: 16),
                        ),
                        Row(
                       
                          children: [
                         
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(height: 25,
                              width: 100,
                              decoration: BoxDecoration(color: Colors.grey.shade200, ),
                                child: Row(    spacing: 8,
                                  children: [Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Text("Size",style: TextStyle(fontSize: 16),),
                                  ),
                                    DropdownButton(
                                      
                                      icon: Icon(Icons.keyboard_arrow_down_outlined),
                                      underline: SizedBox(),
                                      value: size,
                                      items: ["xl", "xxl", 'm', "l", "s"]
                                          .map(
                                            (e) => DropdownMenuItem(
                                              value: e,
                                              child: Text(e.toUpperCase()),
                                            ),
                                          )
                                          .toList(),
                                    
                                      onChanged: (value) {
                                        setState(() {
                                          size = value!;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 10,),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(height: 25,
                              width: 75,
                              decoration: BoxDecoration(color: Colors.grey.shade200),
                                child: Row(spacing: 8,
                                  children: [ Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Text("Qty",style: TextStyle(fontSize: 16),),
                                  ),
                                
                                    DropdownButton( icon:  Icon(Icons.keyboard_arrow_down_outlined),
                                  underline:SizedBox(),
                                      value: qty,
                                      items: [1,2,3,4,].map((e) => DropdownMenuItem(value: e, child:  Text(e.toString())),).toList(), onChanged: (value){ setState(() {
                                          qty = value!;
                                        });}),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(children: [
                          Text("Delivery by ",style: TextStyle(fontSize: 16),),SizedBox(width: 5,),
                          Text('10 May 2XXX',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
                        ],)
                      ],
                    ),

                  ],
                ),
              ),
            ),
            SizedBox(height: 40),
            Row(
              children: [
                Icon(Icons.discount_outlined),
                Text("Apply Coupons", style: TextStyle(fontSize: 16)),
                Spacer(),
                Text(
                  "Select",
                  style: TextStyle(color: Colors.red, fontSize: 13),
                ),
              ],
            ),
            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                "Order Payment Details",
                style: TextStyle(fontSize: 17),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text("Order Amounts", style: TextStyle(fontSize: 17)),
                Spacer(),
                Text("7,000.00"),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text("Convenience", style: TextStyle(fontSize: 17)),
                SizedBox(width: 10),
                Text(
                  "Know More",
                  style: TextStyle(fontSize: 15, color: Colors.red),
                ),
                Spacer(),
                Text(
                  "Apply Coupon",
                  style: TextStyle(fontSize: 17, color: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text("Delivery Fee", style: TextStyle(fontSize: 17)),
                Spacer(),
                Text(
                  "Free",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),SizedBox(height: 20),

            Divider(),
            SizedBox(height: 20),
            Row(
              children: [
                Text("Order Total", style: TextStyle(fontSize: 17)),
                Spacer(),
                Text("7,000.00", style: TextStyle(fontSize: 17)),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text("EMI  Available ", style: TextStyle(fontSize: 17)),
                SizedBox(width: 10),
                Text(
                  "Details",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            Column(
              children: [
                Text(
                  "7,000.00",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Text(
                  "View Details",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            SizedBox(width: 20),
            SizedBox(
              width: 200,
              height: 60,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: Text(
                  "Proceed to Payment",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
