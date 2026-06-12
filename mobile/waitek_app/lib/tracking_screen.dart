import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'utils/whatsapp_helper.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  double progress = 0.6; // Simulation: 60% completion

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تتبع الطلب', style: GoogleFonts.alexandria()),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Simulated Map
          Container(
            height: 300,
            width: double.infinity,
            color: Colors.blue[50],
            child: Stack(
              children: [
                const Center(child: Icon(Icons.map, size: 100, color: Colors.blue)),
                // Driver Avatar on map
                Positioned(
                  top: 100,
                  left: 150,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
                        child: const Icon(Icons.local_shipping, color: Colors.white, size: 20),
                      ),
                      const Text('السائق الآن', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                // Home Icon on map
                const Positioned(
                  bottom: 50,
                  right: 50,
                  child: Icon(Icons.home, color: Colors.red, size: 40),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const CircleAvatar(radius: 25, backgroundImage: NetworkImage('https://via.placeholder.com/150')),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('محمد الكبسي', style: GoogleFonts.alexandria(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('وايت متوسط - رقم اللوحة: 12345/3', style: GoogleFonts.alexandria(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => WhatsAppHelper.openWhatsApp('777777777', 'مرحباً، بخصوص طلب الماء..'),
                        icon: const Icon(Icons.whatsapp, color: Colors.green, size: 30),
                      ),
                    ],
                  ),
                  const Divider(height: 40),
                  
                  // Status Timeline
                  _buildStatusItem('تم قبول الطلب', true),
                  _buildStatusItem('في الطريق إليك', true),
                  _buildStatusItem('وصل للموقع', false),
                  _buildStatusItem('تمت التعبئة', false),
                  
                  const Spacer(),
                  
                  // Smart Alert Simulation
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.orange[50], borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      children: [
                        const Icon(Icons.notifications_active, color: Colors.orange),
                        const SizedBox(width: 10),
                        Expanded(child: Text('تنبيه ذكي: سيصل السائق لخزانك خلال دقيقتين', style: GoogleFonts.alexandria(fontSize: 12, color: Colors.orange[900]))),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => _showRatingDialog(context),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50)),
                    child: Text('تقييم الخدمة والجودة', style: GoogleFonts.alexandria()),
                  ),
                  
                  const SizedBox(height: 10),
                  Text(
                    'الوقت المتوقع للوصول: 15 دقيقة',
                    style: GoogleFonts.alexandria(fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showRatingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تقييم الخدمة', textAlign: TextAlign.center, style: GoogleFonts.alexandria()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('كيف كانت جودة المياه وسرعة السائق؟', style: GoogleFonts.alexandria(fontSize: 14)),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.amber, size: 40),
                Icon(Icons.star, color: Colors.amber, size: 40),
                Icon(Icons.star, color: Colors.amber, size: 40),
                Icon(Icons.star, color: Colors.amber, size: 40),
                Icon(Icons.star_border, color: Colors.amber, size: 40),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(hintText: 'أضف تعليقك هنا...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
              textAlign: TextAlign.right,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إرسال التقييم')),
        ],
      ),
    );
  }

  Widget _buildStatusItem(String title, bool isDone) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            title,
            style: GoogleFonts.alexandria(
              color: isDone ? Colors.black : Colors.grey,
              fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          const SizedBox(width: 15),
          Icon(
            isDone ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isDone ? Colors.green : Colors.grey,
          ),
        ],
      ),
    );
  }
}
