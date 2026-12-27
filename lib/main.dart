// import 'package:flutter/material.dart';
// import 'package:pinterest/screens/tabs.dart';
// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp( 
//       debugShowCheckedModeBanner: false,
//        home : Tabs()
//        ); // MaterialApp
//   }
// }




 




import 'package:flutter/material.dart';

void main() {
  runApp(ContactApp());
}

class ContactApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ContactHome(),
    );
  }
}

class ContactHome extends StatefulWidget {
  @override
  _ContactHomeState createState() => _ContactHomeState();
}

class _ContactHomeState extends State<ContactHome> {

  String output = "SQL Query Output Will Appear Here";

  // INSERT QUERY
  void insertContact() {
    String query = '''
INSERT INTO Contact (id, name, phone, email)
VALUES (1, 'Sakshi', '9876543210', 'sakshi@gmail.com');
''';

    setState(() {
      output = query;
    });
  }

  // UPDATE QUERY
  void updateContact() {
    String query = '''
UPDATE Contact
SET phone = '9999999999'
WHERE id = 1;
''';

    setState(() {
      output = query;
    });
  }

  // DELETE QUERY
  void deleteContact() {
    String query = '''
DELETE FROM Contact
WHERE id = 1;
''';

    setState(() {
      output = query;
    });
  }

  // SELECT QUERY
  void retrieveContact() {
    String query = '''
SELECT * FROM Contact;
''';

    setState(() {
      output = query;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contact SQL Dummy App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            ElevatedButton(
              onPressed: insertContact,
              child: Text("Insert Contact"),
            ),

            ElevatedButton(
              onPressed: updateContact,
              child: Text("Update Contact"),
            ),

            ElevatedButton(
              onPressed: deleteContact,
              child: Text("Delete Contact"),
            ),

            ElevatedButton(
              onPressed: retrieveContact,
              child: Text("Retrieve Contact"),
            ),

            SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: Text(
                output,
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}