import 'package:app3/core/constants/color.dart';
import 'package:app3/features/home/model/item_model.dart';
import 'package:app3/features/home/view/widgets/custom_category.dart';
import 'package:app3/features/home/view/widgets/custom_item.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 280,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 34, 34, 34),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 68,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Location",
                          style: GoogleFonts.sora(
                            fontSize: 12,
                            letterSpacing: 1,
                            color: Color(0xffCCCCCC),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Bilzen, Tanjungbalai",
                          style: GoogleFonts.sora(
                            fontSize: 14,
        
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  prefixIcon: Icon(
                                    Icons.search,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                  hintText: "Search Coffee",
                                  hintStyle: GoogleFonts.sora(
                                    fontSize: 14,
                                    color: Color.fromARGB(255, 225, 224, 224),
                                  ),
                                  filled: true,
                                  fillColor: Color.fromARGB(255, 49, 49, 49),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Appcolor.primaryColor,
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.list_rounded, size: 35),
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 80),
                SizedBox(
                  height: 65,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      CustomCategory(title: "All Coffee", isselected: true),
                      CustomCategory(title: "Macchiato"),
                      CustomCategory(title: "Latte"),
                      CustomCategory(title: "Americano"),
                    ],
                  ),
                ),
        
                Expanded(
                  child: GridView.builder(
                    itemCount: ItemModel.items.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 24,
                      childAspectRatio: 0.7,
                      ),
                     itemBuilder:(context, index) {
                       return CustomItem(item: ItemModel.items[index]);
                     }, ),
                )
              ],
            ),
        
            Positioned(
              top: 211,
              right: 24,
              left: 24,
              child: Container(
                width: 327,
                height: 150,
        
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage("assets/Banner 1.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 16),
                  child: Column(
                    spacing: 3,
                    crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                    Container(
                      width: 65,
                      height: 28,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xffED5151),
                        ),
                      child: Center(
                        child: Text("Promo",
                        style: GoogleFonts.sora(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          
                        )),
                      ),
                    ),
                    Container(
                      color: Color(0xff313131),
                    
                      child: Text("Buy one get",
                      style: GoogleFonts.sora(               
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.2
                      ),
                      ),
                    ),
                    const SizedBox(height: 4),
                     Container(
                      color: Color(0xff313131),
                      child: Text("one FREE",
                      style: GoogleFonts.sora(               
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.2
                      ),
                      ),
                    ),
                   ],
                  ),
                )),
              ),
              
            
          ],
        ),
      ),
    );
  }
}
