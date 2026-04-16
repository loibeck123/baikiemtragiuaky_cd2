import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  // Biến quản lý Chế độ tối
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Màu nền thay đổi linh hoạt theo chế độ tối
      backgroundColor: _isDarkMode ? const Color(0xFF121212) : const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: const Text(
          "DỰ ÁN THI GIỮA KỲ",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      // --- MENU DRAWER ---
      drawer: Drawer(
        backgroundColor: _isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        child: Column(
          children: [
            // Header Menu (Thông tin sinh viên)
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3F51B5), Color(0xFF512DA8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              currentAccountPicture: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const CircleAvatar(
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
              ),
              accountName: const Text(
                "Hoàng Đức Lợi",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text("Lớp: DCCNTT13.10.19"),
            ),

            // Các mục lựa chọn trong Menu
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: [
                  _buildMenuItem(
                    icon: Icons.home_rounded,
                    title: "Trang chủ",
                    onTap: () => Navigator.pop(context),
                    isSelected: true,
                  ),
                  _buildMenuItem(
                    icon: Icons.account_circle_rounded,
                    title: "Hồ sơ cá nhân",
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/about');
                    },
                  ),
                  _buildMenuItem(
                    icon: Icons.settings_rounded,
                    title: "Cài đặt",
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/settings');
                    },
                  ),

                  const Divider(),

                  // CHẾ ĐỘ TỐI: Nằm gọn gàng trong Menu
                  ListTile(
                    leading: Icon(
                        Icons.dark_mode,
                        color: _isDarkMode ? Colors.amber : Colors.indigo
                    ),
                    title: Text(
                      "Chế độ tối",
                      style: TextStyle(
                          color: _isDarkMode ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                    trailing: Switch(
                      value: _isDarkMode,
                      activeColor: Colors.amber,
                      onChanged: (value) {
                        setState(() {
                          _isDarkMode = value;
                        });
                      },
                    ),
                  ),

                  _buildMenuItem(
                    icon: Icons.info_outline_rounded,
                    title: "Về ứng dụng",
                    onTap: () => _showAboutDialog(context),
                  ),
                ],
              ),
            ),

            // Chân trang Menu
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                "Version 1.0.0 - EAU",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),

      // --- TRANG CHÍNH TỐI GIẢN ---
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hiệu ứng icon thay đổi theo chế độ tối
            Icon(
              _isDarkMode ? Icons.wb_sunny_rounded : Icons.flutter_dash_rounded,
              size: 100,
              color: _isDarkMode ? Colors.amber : Colors.indigo.withOpacity(0.5),
            ),
            const SizedBox(height: 20),
            Text(
              "Chào mừng bạn đến với ứng dụng!",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: _isDarkMode ? Colors.white : Colors.black54,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _isDarkMode ? "Bạn đang ở giao diện ban đêm" : "Chúc bạn một ngày học tập vui vẻ!",
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // Hàm tạo Widget cho từng mục Menu
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isSelected = false
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.indigo.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
            icon,
            color: isSelected ? Colors.indigo : (_isDarkMode ? Colors.white70 : Colors.grey[700])
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: _isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
        onTap: onTap,
      ),
    );
  }

  // Hiển thị hộp thoại thông tin ứng dụng
  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: "Student Manager App",
      applicationVersion: "1.0.0",
      applicationIcon: const FlutterLogo(size: 40),
      children: [
        const Text("Đồ án môn Lập trình di động."),
        const Text("Sinh viên thực hiện: Hoàng Đức Lợi."),
      ],
    );
  }
}