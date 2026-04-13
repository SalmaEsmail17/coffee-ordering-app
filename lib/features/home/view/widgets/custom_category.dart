import 'package:app3/core/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomCategory extends StatelessWidget {
  const CustomCategory({super.key,this.isselected=false, required this.title});
 final bool isselected;
 final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        height: 29,
        width:87 ,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: isselected?Appcolor.primaryColor:Color(0xffEDEDED),
      
        ),
        child: Center(child: Text(title,
        style: GoogleFonts.sora(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: isselected?Colors.white:Color(0xff313131),
        ))),
      ),
    );
  }
}