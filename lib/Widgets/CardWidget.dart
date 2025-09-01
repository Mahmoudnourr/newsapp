import 'package:flutter/material.dart';

class CardWidget extends StatefulWidget 
{
  const CardWidget({super.key,required this.title,required this.image});
  final String title;
  final String image;

  @override
  State<CardWidget> createState() => _CardwidgetState();

}

class _CardwidgetState extends State<CardWidget>
{
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 120,
        width: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(widget.image),
            fit: BoxFit.cover,
           /// opacity: 0.5,
          ),
      
           
        ),
        child: Center(
          child: 
          Text(widget.title,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),)
        ),
      ),
    );
  }
}
