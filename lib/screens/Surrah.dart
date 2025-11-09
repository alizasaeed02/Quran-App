import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: QuranApp(),
  ));
}

class QuranApp extends StatefulWidget {
  @override
  _QuranAppState createState() => _QuranAppState();
}

class _QuranAppState extends State<QuranApp> {
  final surahs = List.generate(114, (index) => QuranSurah(index + 1,''));
  List<QuranSurah> favoriteSurahs = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quran Surahs'),
      ),
      body: Column(
        children: [
          Container(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: favoriteSurahs.length,
              itemBuilder: (BuildContext context, int index) {
                final surah = favoriteSurahs[index];
                return Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.red,
                    radius: 30,
                    child: Text(
                      surah.number.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Divider(),
          Expanded(
            child: ListView.separated(
              itemCount: surahs.length,
              itemBuilder: (BuildContext context, int index) {
                final surah = surahs[index];
                return ListTile(
                  title: Text('Surah ${surah.number}: ${surah.name}'),
                  subtitle: Text('Surah Number: ${surah.number}'),
                  onTap: () {
                    setState(() {
                      if(favoriteSurahs.contains(surah)){
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('surah ${surah.number} is already exist'))
                        );
                      }
                      else{
                        favoriteSurahs.add(surah);
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('surah ${surah.number} is added to favourite'),
                              duration: Duration(seconds: 1),
                            )
                        );
                      }

                    });
                  },
                );
              }, separatorBuilder: (BuildContext context, int index) {
              return Divider();
            },
            ),
          ),
        ],
      ),
    );
  }
}

class QuranSurah {
  final int number;
  final String name;

  QuranSurah( this.number, this.name );
}
