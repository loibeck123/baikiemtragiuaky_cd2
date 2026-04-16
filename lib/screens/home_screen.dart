import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';

class NewsHomeScreen extends StatefulWidget {
  const NewsHomeScreen({super.key});

  @override
  State<NewsHomeScreen> createState() => _NewsHomeScreenState();
}

class _NewsHomeScreenState extends State<NewsHomeScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Tải dữ liệu khi vừa vào App
    Future.microtask(() => context.read<NewsProvider>().fetchNews());
  }

  @override
  Widget build(BuildContext context) {
    final newsProv = context.watch<NewsProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
        title: _isSearching
            ? TextField(
          controller: _searchController,
          autofocus: true,
          // FIX: Chữ màu trắng để không trùng nền xanh
          style: const TextStyle(color: Colors.white, fontSize: 18),
          decoration: const InputDecoration(
            hintText: "Tìm kiếm tiêu đề...",
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
          onChanged: (val) => newsProv.searchNews(val),
        )
            : const Text(
          "TIN TỨC MỚI NHẤT",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          // Nút Tìm kiếm
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                  newsProv.searchNews("");
                }
              });
            },
          ),
          // NÚT REFRESH CÓ THÔNG BÁO (SnackBar)
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () async {
              await newsProv.fetchNews();
              if (newsProv.errorMessage.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Đã cập nhật tin tức mới nhất!'),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.indigo),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage('assets/images/avatar.jpg'),
              ),
              accountName: const Text("Hoàng Đức Lợi", style: TextStyle(fontWeight: FontWeight.bold)),
              accountEmail: const Text("Lớp: DCCNTT13.10.19"),
            ),
            ListTile(
              leading: const Icon(Icons.newspaper, color: Colors.indigo),
              title: const Text("Trang chủ tin tức"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.red),
              title: const Text("Tin tức yêu thích"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/favorite');
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.indigo),
              title: const Text("Hồ sơ cá nhân"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/about');
              },
            ),
            // KHÔI PHỤC MỤC CÀI ĐẶT
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.indigo),
              title: const Text("Cài đặt hệ thống"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/settings');
              },
            ),
            const Divider(),
            SwitchListTile(
              secondary: Icon(newsProv.isDarkMode ? Icons.dark_mode : Icons.light_mode),
              title: const Text("Chế độ tối"),
              value: newsProv.isDarkMode,
              onChanged: (value) => newsProv.toggleTheme(value),
            ),
          ],
        ),
      ),
      body: newsProv.isLoading && newsProv.items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: () => newsProv.fetchNews(),
        child: newsProv.items.isEmpty
            ? const Center(child: Text("Không tìm thấy kết quả."))
            : ListView.builder(
          padding: const EdgeInsets.all(10),
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: newsProv.items.length,
          itemBuilder: (ctx, i) {
            final item = newsProv.items[i];
            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                onTap: () {
                  Navigator.pushNamed(context, '/detail', arguments: item);
                },
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => const Icon(Icons.broken_image),
                  ),
                ),
                title: Text(item.title, maxLines: 1, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(item.body, maxLines: 2),
              ),
            );
          },
        ),
      ),
    );
  }
}