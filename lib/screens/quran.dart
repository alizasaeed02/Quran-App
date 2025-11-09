import 'package:flutter/material.dart';
import 'Surrah.dart';
import 'ahadis.dart';
class quran extends StatefulWidget {
  const quran({super.key});

  @override
  State<quran> createState() => _quranState();
}

class _quranState extends State<quran> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
                onPressed :(){
      Navigator.push(context, MaterialPageRoute(builder: (context) => QuranApp()));
      },
          child: Text('Quran', style: TextStyle(
            fontSize: 30.0,   // Font size
            color: Colors.blue,  // Text color
          ),
            ),
            ),
            SizedBox(height: 30,),
            ElevatedButton(
                onPressed :(){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SurrahsGrid()));
                },
                child: Text('Ahadis',
              style: TextStyle(
                fontSize: 30.0,   // Font size
                color: Colors.blue,  // Text color
              ),
            )
            )
          ],
        ),
      ),
    );
  }
}
