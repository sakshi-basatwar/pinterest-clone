


// import 'package:flutter/material.dart';
// import 'package:pinterest/screens/search_two.dart';

// class SearchHistoryPage extends StatelessWidget {
//   final List<Map<String, String>> searchItems = [
//     {
//       "title": "morning walking girl animated casual walk",
//       "image": "https://cdn-icons-png.flaticon.com/512/3940/3940403.png",
//     },
//     {
//       "title": "morning walking girl animated",
//       "image": "https://cdn-icons-png.flaticon.com/512/3940/3940417.png",
//     },
//     {
//       "title": "morning walking girl anime",
//       "image": "",
//     },
//     {
//       "title": "rakshabandhan photo poses with brother",
//       "image": "https://cdn-icons-png.flaticon.com/512/3940/3940410.png",
//     },
//     {
//       "title": "colour theme for WalkMate",
//       "image": "https://cdn-icons-png.flaticon.com/512/3940/3940420.png",
//     },
//     {
//       "title": "devil fruit keychain from paper",
//       "image": "https://cdn-icons-png.flaticon.com/512/3940/3940430.png",
//     },
//     {
//       "title": "devil fruit keychain",
//       "image": "https://cdn-icons-png.flaticon.com/512/3940/3940435.png",
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Search bar
//             Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       style: const TextStyle(color: Colors.white),
//                       decoration: InputDecoration(
//                         hintText: "Search for ideas",
//                         hintStyle: const TextStyle(color: Colors.grey),
//                         prefixIcon: const Icon(Icons.search, color: Colors.white),
//                         suffixIcon:
//                             const Icon(Icons.camera_alt, color: Colors.white),
//                         filled: true,
//                         fillColor: Colors.grey.shade900,
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                       onSubmitted: (query) {
//                         // Navigate to new page with search query
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => SearchResultPage(query: query),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   const Text(
//                     "Cancel",
//                     style: TextStyle(color: Colors.white, fontSize: 16),
//                   )
//                 ],
//               ),
//             ),

//             // List of search history
//             Expanded(
//               child: ListView.builder(
//                 itemCount: searchItems.length,
//                 itemBuilder: (context, index) {
//                   final item = searchItems[index];
//                   return ListTile(
//                     leading: item["image"]!.isNotEmpty
//                         ? ClipRRect(
//                             borderRadius: BorderRadius.circular(6),
//                             child: Image.network(
//                               item["image"]!,
//                               width: 50,
//                               height: 50,
//                               fit: BoxFit.cover,
//                             ),
//                           )
//                         : Container(
//                             width: 50,
//                             height: 50,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             child: const Icon(Icons.history, color: Colors.grey),
//                           ),
//                     title: Text(
//                       item["title"]!,
//                       style: const TextStyle(color: Colors.black, fontSize: 14),
//                     ),
//                     trailing: const Icon(Icons.close, color: Colors.white),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // New page that opens on search




import 'package:flutter/material.dart';
import 'package:pinterest/screens/search_two.dart';

class SearchHistoryPage extends StatelessWidget {
  final List<Map<String, String>> searchItems = [
    {
      "title": "morning walking girl animated casual walk",
      "image": "https://cdn-icons-png.flaticon.com/512/3940/3940403.png",
    },
    {
      "title": "morning walking girl animated",
      "image": "https://cdn-icons-png.flaticon.com/512/3940/3940417.png",
    },
    {
      "title": "morning walking girl anime",
      "image": "",
    },
    {
      "title": "rakshabandhan photo poses with brother",
      "image": "https://cdn-icons-png.flaticon.com/512/3940/3940410.png",
    },
    {
      "title": "colour theme for WalkMate",
      "image": "https://cdn-icons-png.flaticon.com/512/3940/3940420.png",
    },
    {
      "title": "devil fruit keychain from paper",
      "image": "https://cdn-icons-png.flaticon.com/512/3940/3940430.png",
    },
    {
      "title": "devil fruit keychain",
      "image": "https://cdn-icons-png.flaticon.com/512/3940/3940435.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Search bar with back button
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  // Back button
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  Expanded(
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Search for ideas",
                        hintStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: const Icon(Icons.search, color: Colors.white),
                        suffixIcon:
                            const Icon(Icons.camera_alt, color: Colors.white),
                        filled: true,
                        fillColor: Colors.grey.shade900,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (query) {
                        // Navigate to new page with search query
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SearchResultPage(query: query),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  )
                ],
              ),
            ),

            // List of search history
            Expanded(
              child: ListView.builder(
                itemCount: searchItems.length,
                itemBuilder: (context, index) {
                  final item = searchItems[index];
                  return ListTile(
                    leading: item["image"]!.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.network(
                              item["image"]!,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(Icons.history, color: Colors.grey),
                          ),
                    title: Text(
                      item["title"]!,
                      style: const TextStyle(color: Colors.black, fontSize: 14),
                    ),
                    trailing: const Icon(Icons.close, color: Colors.grey),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}