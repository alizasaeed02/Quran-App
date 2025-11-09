import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SurrahsGrid(),
  ));
}

class SurrahsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ahadis'),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2.0, // Adjust the aspect ratio to make items smaller
        ),
        itemBuilder: (context, index) {
          return SurrahTile(surrahNumber: index + 1);
        },
        itemCount: 10,
      ),
    );
  }
}

class SurrahTile extends StatelessWidget {
  final int surrahNumber;

  SurrahTile({required this.surrahNumber});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          // Add your navigation logic when a Surah is tapped
        },
        child: Center(
          child: Text(
            'Ahadis $surrahNumber',
            style: TextStyle(fontSize: 16.0), // Reduce the font size
          ),
        ),
      ),
    );
  }
}
