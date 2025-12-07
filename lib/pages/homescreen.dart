import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   int isSelected=0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Our Produts", style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildProductCategory(index:0,name: "All Products", isSelected: true,),
               _buildProductCategory(index:0,name: "Jackets", isSelected: null,),
                _buildProductCategory(index:0,name: "Sneakers", isSelected: null,),
            ],
          )
        ],
      ),
    );
  }
}
_buildProductCategory( {required int index, required String name, required dynamic isSelected})=> Container(
  width: 90,
  height: 40,
  margin: EdgeInsets.only(right: 10, top: 10),
  decoration: BoxDecoration(
    color: isSelected ==index? Colors.red:Colors.red.shade300,
    borderRadius: BorderRadius.circular(8),
  ),
  child: Center(
    child: Text(name, style: TextStyle(
      color: Colors.white,
    ),),
  ),
);