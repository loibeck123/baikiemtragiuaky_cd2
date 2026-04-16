import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Màu nền hơi xanh xám dịu mắt
      extendBodyBehindAppBar: true, // Cho phép body tràn lên dưới AppBar
      appBar: AppBar(
        title: const Text("Hồ sơ sinh viên", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent, // Trong suốt để lộ Gradient bên dưới
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header với Gradient và bo góc mạnh
            Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3F51B5), Color(0xFF512DA8)], // Indigo to Deep Purple
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(80),
                ),
              ),
            ),

            // Card chính chứa thông tin
            Transform.translate(
              offset: const Offset(0, -100),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // Ảnh đại diện có viền sáng
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 5),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10))
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 70,
                        backgroundImage: AssetImage('assets/images/avatar.jpg'),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      "Hoàng Đức Lợi",
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF2D3436)),
                    ),
                    const Text(
                      "ĐẠI HỌC CÔNG NGHỆ ĐÔNG Á",
                      style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                    ),

                    const SizedBox(height: 25),

                    // Hàng chứa các thông tin nổi bật (Stats)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatItem("Khoa", "CNTT"),
                        _buildStatItem("Khóa", "K13"),
                        _buildStatItem("Kỳ", "Giữa kỳ"),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // Card thông tin chi tiết
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))
                        ],
                      ),
                      child: Column(
                        children: [
                          _buildDetailRow(Icons.fingerprint, "Mã số sinh viên", "20223274"),
                          const Divider(),
                          _buildDetailRow(Icons.school, "Lớp hành chính", "DCCNTT13.10.19"),
                          const Divider(),
                          _buildDetailRow(Icons.menu_book, "Lớp tín chỉ", "CĐTN2.03.K13.07.LH.C04.1_LT"),
                          const Divider(),
                          _buildDetailRow(Icons.info_outline, "Mô tả", "Dự án Flutter bài thi giữa kỳ."),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Các nút mạng xã hội giả lập để App trông thật hơn
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSocialIcon(Icons.facebook, Colors.blue),
                        const SizedBox(width: 20),
                        _buildSocialIcon(Icons.camera_alt, Colors.pink),
                        const SizedBox(width: 20),
                        _buildSocialIcon(Icons.language, Colors.green),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget hiển thị thông tin dạng tóm tắt
  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  // Widget hiển thị dòng chi tiết có icon cách điệu
  Widget _buildDetailRow(IconData icon, String title, String content) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.indigo.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: Colors.indigo, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                Text(content, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF2D3436))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget tạo Icon mạng xã hội
  Widget _buildSocialIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Icon(icon, color: color),
    );
  }
}