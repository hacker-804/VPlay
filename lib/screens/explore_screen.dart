import 'package:flutter/material.dart';
import 'package:vplay/data/content_data.dart'; // ✅ Add this import

class ExploreScreen extends StatefulWidget {
  final Function onVideoSelect;
  final Function onBack;

  const ExploreScreen({
    super.key,
    required this.onVideoSelect,
    required this.onBack,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String searchQuery = '';
  String selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final filteredContent = ContentDatabase.search(searchQuery);
    final categories = ['All', 'TV Series', 'Movie', 'Documentary'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => widget.onBack(),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for movies, series...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          // Category Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          // Content List
          Expanded(
            child: ListView.builder(
              itemCount: filteredContent.length,
              itemBuilder: (context, index) {
                final video = filteredContent[index]; // ✅ VideoContent object
                return ListTile(
                  onTap: () {
                    widget.onVideoSelect(video); // ✅ Pass VideoContent object
                  },
                  leading: Container(
                    width: 50,
                    height: 50,
                    color: Colors.deepPurple[100],
                    child: Center(
                      child: Text(video.imageUrl),
                    ),
                  ),
                  title: Text(video.title),
                  subtitle: Text('${video.category} • ${video.year}'),
                  trailing: Icon(
                    video.isSafe ? Icons.verified : Icons.warning,
                    color: video.isSafe ? Colors.green : Colors.orange,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}