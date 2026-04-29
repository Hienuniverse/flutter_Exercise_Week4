import 'package:flutter/material.dart';

class GridViewPage extends StatelessWidget {
  Widget buildGridItem(int index) {
    return Column(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(12), // Bo góc [cite: 19]
            ),
            child: Center(child: Icon(Icons.star, color: Colors.white)), // Icon ở giữa [cite: 20]
          ),
        ),
        Text("Item ${index + 1}"), // Nhãn văn bản bên dưới [cite: 21]
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Grid Gallery")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text("Fixed Column Grid", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), 
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 3, 
              mainAxisSpacing: 8, 
              crossAxisSpacing: 8, 
              childAspectRatio: 1, 
              children: List.generate(6, (index) => buildGridItem(index)),
            ),
            Divider(height: 40),
            Text("Responsive Grid", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), 
            GridView.extent(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              maxCrossAxisExtent: 150, 
              mainAxisSpacing: 10, 
              crossAxisSpacing: 10, 
              childAspectRatio: 0.8, 
              children: List.generate(6, (index) => buildGridItem(index + 6)),
            ),
          ],
        ),
      ),
    );
  }
}