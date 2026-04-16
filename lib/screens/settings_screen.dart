import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isNotificationOn = true;

  // 1. Khai báo biến để lưu ngôn ngữ đang chọn
  String _selectedLanguage = "Tiếng Việt";

  // 2. Hàm hiển thị hộp thoại chọn ngôn ngữ
  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Chọn ngôn ngữ"),
          content: Column(
            mainAxisSize: MainAxisSize.min, // Giúp hộp thoại vừa vặn với nội dung
            children: [
              RadioListTile<String>(
                title: const Text("Tiếng Việt"),
                value: "Tiếng Việt",
                groupValue: _selectedLanguage,
                onChanged: (String? value) {
                  setState(() {
                    _selectedLanguage = value!;
                  });
                  Navigator.pop(context); // Đóng hộp thoại sau khi chọn
                },
              ),
              RadioListTile<String>(
                title: const Text("English"),
                value: "English",
                groupValue: _selectedLanguage,
                onChanged: (String? value) {
                  setState(() {
                    _selectedLanguage = value!;
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Hủy"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cài đặt hệ thống", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          _buildHeader("Thông báo"),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_active, color: Colors.blue),
            title: const Text("Thông báo ứng dụng"),
            subtitle: const Text("Nhận cập nhật về bài thi và lịch học"),
            value: _isNotificationOn,
            onChanged: (bool value) {
              setState(() {
                _isNotificationOn = value;
              });
            },
          ),
          const Divider(),
          _buildHeader("Tài khoản & Bảo mật"),
          ListTile(
            leading: const Icon(Icons.lock, color: Colors.green),
            title: const Text("Đổi mật khẩu"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Bạn có thể thêm logic đổi mật khẩu tương tự ở đây
            },
          ),

          // 3. Cập nhật ListTile Ngôn ngữ để gọi hàm chọn
          ListTile(
            leading: const Icon(Icons.language, color: Colors.orange),
            title: const Text("Ngôn ngữ"),
            // Hiển thị ngôn ngữ đang được chọn ở phía sau
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_selectedLanguage, style: const TextStyle(color: Colors.grey)),
                const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              ],
            ),
            onTap: _showLanguageDialog, // Gọi hàm hiển thị Dialog khi bấm vào
          ),

          const Divider(),
          _buildHeader("Hỗ trợ"),
          ListTile(
            leading: const Icon(Icons.help_center, color: Colors.red),
            title: const Text("Trung tâm trợ giúp"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.info, color: Colors.blueGrey),
            title: const Text("Phiên bản ứng dụng"),
            trailing: const Text("1.0.0"),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.indigo),
      ),
    );
  }
}