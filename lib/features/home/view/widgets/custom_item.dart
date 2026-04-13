import 'package:app3/core/constants/color.dart';
import 'package:app3/features/details/view/details_screen.dart';
import 'package:app3/features/home/model/item_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomItem extends StatelessWidget {
  const CustomItem({super.key, required this.item});
  final ItemModel item;

  @override

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsScreen(item: item,)),
        );
      },
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Container(
                width: 140,
                height: 128,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Hero(
                  tag: item.image,
                  child: Image.asset(item.image, fit: BoxFit.cover),
                ),
              ),
              Text(
                item.title,
                style: GoogleFonts.sora(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff242424),
                ),
              ),
              Text(
                item.subtitle,
                style: GoogleFonts.sora(fontSize: 12, color: Color(0xffcccccc)),
              ),
              Row(
                children: [
                  Text(
                    "\$ ${item.price}",
                    style: GoogleFonts.sora(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff242424),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Appcolor.primaryColor,
                    ),
                    child: Center(
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.add, color: Colors.white,size: 18,),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
