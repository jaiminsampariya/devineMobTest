class Podcast {
  final int id;
  final String title;
  final String author;
  final String host;
  final String description;
  final String coverImage;
  final DateTime publishedDate;
  final List<Episode> episodes;

  Podcast({
    required this.id,
    required this.title,
    required this.author,
    required this.host,
    required this.description,
    required this.coverImage,
    required this.publishedDate,
    required this.episodes,
  });

  factory Podcast.fromJson(Map<String, dynamic> json) {
    return Podcast(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      host: json['host'],
      description: json['description'],
      coverImage: json['cover_image'],
      publishedDate: DateTime.parse(json['published_date']),
      episodes: (json['episodes'] as List)
          .map((e) => Episode.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "author": author,
      "host": host,
      "description": description,
      "cover_image": coverImage,
      "published_date": publishedDate.toIso8601String(),
      "episodes": episodes.map((e) => e.toJson()).toList(),
    };
  }
}

class Episode {
  final int id;
  final String title;
  final DateTime date;
  final String description;
  final String duration;
  final String audioUrl;
  final bool isPlayed;

  Episode({
    required this.id,
    required this.title,
    required this.date,
    required this.description,
    required this.duration,
    required this.audioUrl,
    required this.isPlayed,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'],
      title: json['title'],
      date: DateTime.parse(json['date']),
      description: json['description'],
      duration: json['duration'],
      audioUrl: json['audio_url'],
      isPlayed: json['is_played'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "date": date.toIso8601String(),
      "description": description,
      "duration": duration,
      "audio_url": audioUrl,
      "is_played": isPlayed,
    };
  }
}
