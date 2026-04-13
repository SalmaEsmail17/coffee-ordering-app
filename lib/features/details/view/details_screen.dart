import 'package:app3/core/constants/color.dart';
import 'package:app3/features/home/model/item_model.dart';
import 'package:app3/features/order/view/screen/order_screen.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, required this.item});
  final ItemModel item;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  String? selectedSize;
  bool isFavorite = false;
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
          "Details",
          style: GoogleFonts.sora(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            color: isFavorite ? Colors.red : Colors.black,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 16,

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 250,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Hero(
                      tag: widget.item.image,
                      child: Image.asset(widget.item.image, fit: BoxFit.cover),
                    ),
                  ),
                ),
                Text(
                  widget.item.title,
                  style: GoogleFonts.sora(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Ice/Hot",
                      style: GoogleFonts.sora(
                        fontSize: 15,
                        color: Color.fromARGB(255, 191, 191, 191),
                      ),
                    ),
                    Icon(
                      Icons.delivery_dining,
                      color: Appcolor.primaryColor,
                      size: 25,
                    ),
                    Icon(Icons.coffee, color: Appcolor.primaryColor, size: 25),
                    Icon(
                      Icons.coffee_maker_sharp,
                      color: Appcolor.primaryColor,
                      size: 25,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: const Color.fromARGB(255, 237, 179, 3),
                      size: 30,
                    ),
                    Text(
                      "4.8",
                      style: GoogleFonts.sora(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                Divider(thickness: 0.7),
                Text(
                  "Description",
                  style: GoogleFonts.sora(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    text: widget.item.description,
                    style: GoogleFonts.sora(
                      fontSize: 14,

                      color: Color(0xffcccccc),
                    ),
                    children: [
                      TextSpan(
                        text: "Read More",
                        style: GoogleFonts.sora(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Appcolor.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "Size",
                  style: GoogleFonts.sora(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(widget.item.size.length, (index) {
                    final size = widget.item.size[index];
                    bool isSelected = selectedSize == size;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSize = size;
                        });
                      },
                      child: Container(
                        width: 95,
                        height: 41,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: isSelected
                              ? Color(0xffC67C4E).withValues(alpha: 0.2)
                              : Color(0xffFFFFFF),
                          border: Border.all(
                            color: isSelected
                                ? Appcolor.primaryColor
                                : Color(0xffE3E3E3),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            size,
                            style: GoogleFonts.sora(
                              fontSize: 14,
                              color: isSelected
                                  ? Appcolor.primaryColor
                                  : Color(0xff313131),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 120,
        
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Row(
            children: [
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Price",
                    style: GoogleFonts.sora(
                      fontSize: 14,
                      color: Color(0xff909090),
                    ),
                  ),

                  Text(
                    "\$ ${widget.item.price}",
                    style: GoogleFonts.sora(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Appcolor.primaryColor,
                    ),
                  ),
                ],
              ),
              SizedBox(width: 34),
              Expanded(
                
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => OrderScreen(item: widget.item,),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolor.primaryColor,
                    fixedSize: Size(double.infinity, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                     
                    )
                  ),
                  child: Text(
                    "Buy Now",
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
}
