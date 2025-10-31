import 'dart:async';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

Future<String> fetchHello() async {
final baseUrl = dotenv.env['API_BASE_URL']!;
final response = await http.get(Uri.parse('$baseUrl/api/hello'));

if (response.statusCode == 200) {
// 서버가 보낸 문자열 그대로 반환
return response.body;
} else {
throw Exception('Failed to load hello message');
}
}

Future<void> main() async {
 WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env"); // assets/.env 로 인식됨
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
const MyApp({super.key});

@override
State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
late Future<String> futureHello;

@override
void initState() {
super.initState();
futureHello = fetchHello();
}

@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Fetch Hello Example',
theme: ThemeData(
colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
),
home: Scaffold(
appBar: AppBar(title: const Text('Server Response Example')),
body: Center(
child: FutureBuilder<String>(
future: futureHello,
builder: (context, snapshot) {
if (snapshot.hasData) {
return Text(
snapshot.data!,
style: const TextStyle(fontSize: 24),
);
} else if (snapshot.hasError) {
return Text(
'Error: ${snapshot.error}',
style: const TextStyle(color: Colors.red),
);
}
return const CircularProgressIndicator();
},
),
),
),
);
}
}
