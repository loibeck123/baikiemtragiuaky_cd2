import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../Model/news_model.dart';

class NewsDetailScreen extends StatelessWidget {
  const NewsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Nhận dữ liệu và kiểm tra an toàn
    final Object? args = ModalRoute.of(context)!.settings.arguments;

    if (args == null || args is! News) {
      return Scaffold(
        appBar: AppBar(title: const Text("Chi tiết")),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/'),
            child: const Text("Dữ liệu lỗi - Quay về Trang chủ"),
          ),
        ),
      );
    }

    final news = args;
    final newsProv = context.watch<NewsProvider>();
    final isFav = newsProv.isFavorite(news);

    return Scaffold(
      appBar: AppBar(
        title: const Text("NỘI DUNG CHI TIẾT"),
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : null),
            onPressed: () => newsProv.toggleFavorite(news),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(news.imageUrl, width: double.infinity, height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Đăng ngày: ${news.date}", style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.grey)),
                  const SizedBox(height: 10),
                  Text(news.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
                  const Divider(height: 30),
                  Text(news.body + "\n\n" + news.body, style: const TextStyle(fontSize: 16, height: 1.5)),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text("QUAY LẠI TRANG CHỦ"),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}