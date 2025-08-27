import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Flutter Demo',
      theme: CupertinoThemeData(
       primaryColor: Colors.blueGrey
      ),
      home:Homepage(),
    );
  }
}
class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CupertinoNavigationBar.large(
        largeTitle: Text('Profile', style: TextStyle(color: Colors.blue)),
      ),
      body: ListView(
        children: [
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.accessibility_outlined)),
          title: Text('Alex'),
          subtitle: Text('Senior Engineer'),
          ),
          Card(
            color: Colors.blueGrey,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
              children: [
              CircleAvatar(child: Icon(Icons.access_time_outlined)),
              SizedBox(width: MediaQuery.sizeOf(context).width -84, 
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text('Alex',
                  style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  ),
                  ),
                ), Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text('senior engineer'),
                )],)
              )],
                         ),
            ),
          ),
       ],
      ),
    );
  }
}



