import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favList = context.watch<NewsProvider>().favoriteItems;

    return Scaffold(
      appBar: AppBar(title: const Text("TIN TỨC YÊU THÍCH")),
      body: favList.isEmpty
          ? const Center(child: Text("Chưa có bài báo yêu thích nào."))
          : ListView.builder(
        itemCount: favList.length,
        itemBuilder: (ctx, i) {
          final item = favList[i];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(item.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
              title: Text(item.title, maxLines: 1),
              onTap: () => Navigator.pushNamed(context, '/detail', arguments: item),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => context.read<NewsProvider>().toggleFavorite(item),
              ),
            ),
          );
        },
      ),
    );
  }
}