class VideoContent {
  final String title;
  final String category;
  final double rating;
  final int year;
  final String imageUrl;
  final bool isSafe;
  final bool isFeatured;
  final Duration duration;
  final List<String> genres;
  final String youtubeVideoId; // ✅ Added YouTube video ID
  final String description; // ✅ Added description

  const VideoContent({
    required this.title,
    required this.category,
    required this.rating,
    required this.year,
    required this.imageUrl,
    required this.isSafe,
    required this.isFeatured,
    required this.duration,
    required this.genres,
    required this.youtubeVideoId, // ✅ Added parameter
    required this.description, // ✅ Added parameter
  });
}

class ContentDatabase {
  static final List<VideoContent> allContent = [
    VideoContent(
      title: "Stranger Things",
      category: "TV Series",
      rating: 4.8,
      year: 2016,
      imageUrl: "🎬",
      isSafe: false,
      isFeatured: true,
      duration: Duration(minutes: 50),
      genres: ["Sci-Fi", "Horror", "Drama"],
      youtubeVideoId: "b9EkMc79ZSU", // ✅ YouTube trailer
      description: "A group of kids in a small town uncover supernatural mysteries and government conspiracies.",
    ),
    VideoContent(
      title: "The Crown",
      category: "TV Series",
      rating: 4.6,
      year: 2016,
      imageUrl: "👑",
      isSafe: true,
      isFeatured: true,
      duration: Duration(minutes: 58),
      genres: ["Drama", "History"],
      youtubeVideoId: "JWtnJjn6ng0", // ✅ YouTube trailer
      description: "Follows the political rivalries and romance of Queen Elizabeth II's reign.",
    ),
    VideoContent(
      title: "Planet Earth II",
      category: "Documentary",
      rating: 4.9,
      year: 2016,
      imageUrl: "🌍",
      isSafe: true,
      isFeatured: false,
      duration: Duration(minutes: 49),
      genres: ["Nature", "Documentary"],
      youtubeVideoId: "c8aFcHFu8QM", // ✅ YouTube trailer
      description: "A stunning documentary series exploring wildlife habitats around the world.",
    ),
    VideoContent(
      title: "Avengers: Endgame",
      category: "Movie",
      rating: 4.7,
      year: 2019,
      imageUrl: "🦸",
      isSafe: false,
      isFeatured: true,
      duration: Duration(hours: 3, minutes: 1),
      genres: ["Action", "Adventure", "Sci-Fi"],
      youtubeVideoId: "TcMBFSGVi1c", // ✅ YouTube trailer
      description: "The remaining Avengers must figure out a way to bring back their vanquished allies.",
    ),
    VideoContent(
      title: "The Office",
      category: "TV Series",
      rating: 4.8,
      year: 2005,
      imageUrl: "📺",
      isSafe: true,
      isFeatured: false,
      duration: Duration(minutes: 22),
      genres: ["Comedy", "Mockumentary"],
      youtubeVideoId: "Lho30uiIglc", // ✅ YouTube trailer
      description: "A mockumentary on a group of typical office workers in a mundane paper company.",
    ),
    VideoContent(
      title: "Blue Planet",
      category: "Documentary",
      rating: 4.8,
      year: 2017,
      imageUrl: "🐠",
      isSafe: true,
      isFeatured: false,
      duration: Duration(minutes: 58),
      genres: ["Nature", "Ocean", "Documentary"],
      youtubeVideoId: "_38JDGnr0vA", // ✅ YouTube trailer
      description: "A breathtaking exploration of the world's oceans and marine life.",
    ),
    VideoContent(
      title: "Breaking Bad",
      category: "TV Series",
      rating: 4.9,
      year: 2008,
      imageUrl: "🧪",
      isSafe: false,
      isFeatured: false,
      duration: Duration(minutes: 49),
      genres: ["Crime", "Drama", "Thriller"],
      youtubeVideoId: "HhesaQXLuRY", // ✅ YouTube trailer
      description: "A high school chemistry teacher turned meth manufacturer partners with a former student.",
    ),
    VideoContent(
      title: "Friends",
      category: "TV Series",
      rating: 4.7,
      year: 1994,
      imageUrl: "☕",
      isSafe: true,
      isFeatured: false,
      duration: Duration(minutes: 22),
      genres: ["Comedy", "Romance"],
      youtubeVideoId: "Izf8Rv7k_MM", // ✅ YouTube trailer
      description: "Follows the personal and professional lives of six twenty-something friends in Manhattan.",
    ),
    // ✅ Added more content with YouTube IDs
    VideoContent(
      title: "The Lion King",
      category: "Movie",
      rating: 4.9,
      year: 1994,
      imageUrl: "🦁",
      isSafe: true,
      isFeatured: true,
      duration: Duration(hours: 1, minutes: 28),
      genres: ["Animation", "Family", "Musical"],
      youtubeVideoId: "4CbLXeGSDxg", // ✅ YouTube trailer
      description: "A young lion prince flees his kingdom only to learn the true meaning of responsibility.",
    ),
    VideoContent(
      title: "Frozen",
      category: "Movie",
      rating: 4.6,
      year: 2013,
      imageUrl: "❄️",
      isSafe: true,
      isFeatured: false,
      duration: Duration(hours: 1, minutes: 42),
      genres: ["Animation", "Family", "Musical"],
      youtubeVideoId: "TbQm5doF_Uc", // ✅ YouTube trailer
      description: "When a princess with magical powers accidentally traps her kingdom in eternal winter.",
    ),
    VideoContent(
      title: "Cosmos",
      category: "Documentary",
      rating: 4.8,
      year: 2014,
      imageUrl: "🌌",
      isSafe: true,
      isFeatured: true,
      duration: Duration(minutes: 44),
      genres: ["Science", "Documentary", "Space"],
      youtubeVideoId: "8S0q6TJL_UM", // ✅ YouTube trailer
      description: "A documentary series exploring the wonders of the universe and our place in it.",
    ),
    VideoContent(
      title: "The Mandalorian",
      category: "TV Series",
      rating: 4.7,
      year: 2019,
      imageUrl: "🪐",
      isSafe: true,
      isFeatured: true,
      duration: Duration(minutes: 38),
      genres: ["Sci-Fi", "Action", "Adventure"],
      youtubeVideoId: "aOC8E8z_ifw", // ✅ YouTube trailer
      description: "A lone bounty hunter in the outer reaches of the galaxy faces new challenges.",
    ),
  ];

  static List<VideoContent> get featuredContent {
    return allContent.where((content) => content.isFeatured).toList();
  }

  static List<VideoContent> get safeContent {
    return allContent.where((content) => content.isSafe).toList();
  }

  static List<VideoContent> search(String query) {
    if (query.isEmpty) return allContent;
    
    final lowercaseQuery = query.toLowerCase();
    return allContent.where((content) {
      return content.title.toLowerCase().contains(lowercaseQuery) ||
             content.category.toLowerCase().contains(lowercaseQuery) ||
             content.genres.any((genre) => genre.toLowerCase().contains(lowercaseQuery)) ||
             content.description.toLowerCase().contains(lowercaseQuery); // ✅ Added description search
    }).toList();
  }

  static List<VideoContent> getByCategory(String category) {
    if (category == "All") return allContent;
    return allContent.where((content) => content.category == category).toList();
  }

  // ✅ New method to get content by safety rating
  static List<VideoContent> getFamilyFriendly() {
    return allContent.where((content) => content.isSafe && content.rating >= 4.5).toList();
  }

  // ✅ New method to get recently added content
  static List<VideoContent> getRecentContent() {
    return allContent.where((content) => content.year >= 2015).toList();
  }

  // ✅ New method to find video by title
  static VideoContent? findVideoByTitle(String title) {
    try {
      return allContent.firstWhere((content) => content.title == title);
    } catch (e) {
      return null;
    }
  }

  // ✅ New method to get YouTube ID by title
  static String getYouTubeId(String title) {
    final video = findVideoByTitle(title);
    return video?.youtubeVideoId ?? "b9EkMc79ZSU"; // Fallback to Stranger Things
  }
}