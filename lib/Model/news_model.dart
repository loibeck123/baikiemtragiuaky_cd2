class News {
  final int id;
  final String title;
  final String body;
  final String imageUrl;
  final String date;

  News({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.date,
  });

  // Chuyển từ JSON của API sang đối tượng News
  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      // Vì JSONPlaceholder không có ảnh và ngày, ta sẽ giả lập
      imageUrl: "https://picsum.photos/200/300?random=${json['id']}",
      date: "16/04/2026",
    );
  }
}