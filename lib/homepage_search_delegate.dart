// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:search_delegate_api_example/post_model.dart';
// import 'package:super_search_delegate/search_config.dart';
// import 'package:super_search_delegate/super_search_delegate.dart';
// import 'package:http/http.dart' as http;

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key});

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   List<PostModel> postList = [];

//   @override
//   void initState() {
//     fetchData();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: const Text('Super Search Delegate Test'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             TextField(
//               decoration: const InputDecoration(),
//               onTap: () async {
//                 // Show search delegate
//                 final selected = await SuperSearchDelegate.show<PostModel>(
//                   context: context,
//                   config: SearchConfig<PostModel>(
//                     items: postList,
//                     itemBuilder: (context, item, query) {
//                       final title = item.title ?? '';
//                       final lowerTitle = title.toLowerCase();
//                       final lowerQuery = query.toLowerCase();

//                       final matchIndex = lowerTitle.indexOf(lowerQuery);

//                       return ListTile(
//                         title: matchIndex != -1
//                             ? RichText(
//                                 text: TextSpan(
//                                   children: [
//                                     TextSpan(
//                                       text: title.substring(0, matchIndex),
//                                       style: TextStyle(
//                                         color: Theme.of(context)
//                                             .colorScheme
//                                             .inversePrimary,
//                                       ),
//                                     ),
//                                     TextSpan(
//                                       text: title.substring(matchIndex,
//                                           matchIndex + query.length),
//                                       style: const TextStyle(
//                                         color: Colors.red, // Highlighted part
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     TextSpan(
//                                       text: title
//                                           .substring(matchIndex + query.length),
//                                       style: TextStyle(
//                                         color: Theme.of(context)
//                                             .colorScheme
//                                             .inversePrimary,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             : Text(title), // fallback if query doesn't match
//                         subtitle: Text('ID: ${item.body}'),
//                       );
//                     },

//                     // Fields to search on
//                     propertySelector: (item) =>
//                         [item.id.toString(), item.title.toString()],
//                     onItemSelected: (item) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('You selected: ${item.userId}')),
//                       );
//                     },
//                   ),
//                 );

//                 if (selected != null) {
//                   debugPrint(
//                       'Selected item: ${selected.title} (${selected.userId})');
//                 }
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> fetchData() async {
//     var url = Uri.https('jsonplaceholder.typicode.com', 'posts');
//     var response = await http.get(
//       url,
//       headers: {
//         'Authorization':
//             'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImNtZDVodGFwZDAwMHd1eHBkZnIzYXB2cjAiLCJyb2xlIjoiYWRtaW4iLCJjb21wYW55X2lkIjoiY21kNWh0YWZ4MDAwZnV4cGRlYnFmd2R2cSIsImlhdCI6MTc1MzMyODU3NCwiZXhwIjoxNzUzNTg3Nzc0fQ.gtH4U-ey8YvigHFTSigTaliMz65nu2jvj4-2vyzTwXQ',
//       },
//     );
//     if (response.statusCode == 200) {
//       postList = (jsonDecode(response.body) as List)
//           .map((item) => PostModel.fromJson(item))
//           .toList();
//     }
//     debugPrint('Response status: ${response.statusCode}');
//     debugPrint('Response body: ${response.body}');
//   }
// }
