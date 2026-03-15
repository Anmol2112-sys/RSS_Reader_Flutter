import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:webfeed/webfeed.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "RSS Reader",
      debugShowCheckedModeBanner: false,
      home: RSSHomePage(),
    );
  }
}

class RSSHomePage extends StatefulWidget {
  const RSSHomePage({super.key});

  @override
  State<RSSHomePage> createState() => _RSSHomePageState();
}

class _RSSHomePageState extends State<RSSHomePage> {

  List<RssItem> items = [];

  @override
  void initState() {
    super.initState();
    loadFeed();
  }

  Future<void> loadFeed() async {

    const url = "https://rss.nytimes.com/services/xml/rss/nyt/Technology.xml";

    final response = await http.get(Uri.parse(url));

    final channel = RssFeed.parse(response.body);

    setState(() {
      items = channel.items!;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("RSS News Reader"),
      ),

      body: items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {

                final item = items[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    title: Text(item.title ?? "No Title"),
                    subtitle: Text(item.pubDate?.toString() ?? ""),
                  ),
                );
              },
            ),
    );
  }
}
