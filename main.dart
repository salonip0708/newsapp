import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  dynamic mydata = [];
  void initState() {
    super.initState();

    apicall();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
        backgroundColor: const Color.fromARGB(255, 21, 171, 13),
      ),
      body: ListView.builder(
        itemCount: mydata.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white,
            child: ListTile(
              title: Text(mydata[index]['title'].toString()),
              subtitle: Text(mydata[index]['name'].toString()),
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  mydata[index]['urlToImage'].toString(),
                ),
              ),
              trailing: Icon(Icons.favorite, color: Colors.red),
            ),
          );
        },
      ),
    );
  }

  void apicall() async {
    var url = Uri.https('newsapi.org', '/v2/top-headlines', {
      'q': 'apple',
      'from': '2026-04-22',
      'to': '2026-04-22',
      'sortBy': 'popularity',
      'apikey': 'a6f85f140efd4e92ae0d3f7e78988e5a',
    });
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var jsondata = jsonDecode(response.body);
    setState(() {
      mydata = jsondata['articles'];
    });
  }
}
