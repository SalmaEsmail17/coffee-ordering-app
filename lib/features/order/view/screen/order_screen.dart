import 'package:app3/core/constants/color.dart';
import 'package:app3/features/home/model/item_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key, required this.item});
  final ItemModel item;
  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int selectedTab = 0;
  int num = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          color: Colors.black,
        ),
        title: Text(
          "Order",
          style: GoogleFonts.sora(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: tab("Deliver", 0)),
                Expanded(child: tab("Pickup", 1)),
              ],
            ),
            SizedBox(height: 24),
            Text(
              "Delivery Address",
              style: GoogleFonts.sora(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Jl. Kpg Sutoyo",
              style: GoogleFonts.sora(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),

            Text(
              "Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.",
              style: GoogleFonts.sora(fontSize: 13, color: Color(0xffCCCCCC)),
            ),
            SizedBox(height: 16),
            Row(
              spacing: 10,
              children: [
                OutlinedButton(
                  onPressed: () {},
                  child: Row(
                    children: [
                      Icon(
                        Icons.edit_calendar_outlined,
                        size: 15,
                        color: Color(0xff313131),
                      ),
                      Text(
                        "Edit Address",
                        style: GoogleFonts.sora(
                          fontSize: 13,
                          color: Color(0xff313131),
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: Row(
                    children: [
                      Icon(
                        Icons.note_add_outlined,
                        size: 15,
                        color: Color(0xff313131),
                      ),
                      Text(
                        "Add Note",
                        style: GoogleFonts.sora(
                          fontSize: 14,
                          color: Color(0xff313131),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Divider(endIndent: 10, indent: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Hero(
                  tag: widget.item.image,
                  child: Image.asset(widget.item.image, width: 60, height: 60),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.title,
                      style: GoogleFonts.sora(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      widget.item.subtitle,
                      style: GoogleFonts.sora(
                        fontSize: 14,

                        color: Color(0xffcccccc),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 16),
                InkWell(
                  onTap: () {
                    setState(() {
                      if (num > 1) {
                        num--;
                      }
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      border: Border.all(color: Color(0xffEDEDED)),
                    ),
                    child: Icon(Icons.remove, size: 25),
                  ),
                ),
                SizedBox(width: 20),
                Text(
                  "$num",
                  style: GoogleFonts.sora(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 20),
                InkWell(
                  onTap: () {
                    setState(() {
                      num++;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      border: Border.all(color: Color(0xffEDEDED)),
                    ),
                    child: Icon(Icons.add, size: 25),
                  ),
                ),
                SizedBox(width: 5),
              ],
            ),
            Divider(thickness: 3),
            SizedBox(height: 20),
            Text(
              "Payment Summary",
              style: GoogleFonts.sora(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Price",
                  style: GoogleFonts.sora(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  "\$ ${widget.item.price}",
                  style: GoogleFonts.sora(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Appcolor.primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Delivery Fee",
                  style: GoogleFonts.sora(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  "\$ 1.0",
                  style: GoogleFonts.sora(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 170,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
               Align(
                 alignment: Alignment.centerLeft,
                 child: Text(
                      "Cash/Wallet",
                      style: GoogleFonts.sora(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
               ),
              Row(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Icon(Icons.wallet_travel_outlined,color: Appcolor.primaryColor,),
                  Text(
                    "\$ ${widget.item.price + 1.0}",
                    style: GoogleFonts.sora(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Appcolor.primaryColor,
                    ),),
                  Spacer(),
                   Icon(Icons.keyboard_arrow_down_sharp,color: Colors.black,),
                ],),
                SizedBox(height: 20,),
              SizedBox(
              width: double.infinity,
              height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OrderScreen(item: widget.item),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolor.primaryColor,
                   
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    "Order",
                    style: GoogleFonts.sora(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget tab(String text, int index) {
    bool isSelected = selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? Appcolor.primaryColor : Color(0xffEDEDED),
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.sora(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Color(0xff313131),
            ),
          ),
        ),
      ),
    );
  }
}
