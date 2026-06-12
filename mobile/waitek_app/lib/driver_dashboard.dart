import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DriverDashboard extends StatelessWidget {
  const DriverDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('لوحة تحكم السائق', style: GoogleFonts.alexandria()),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_active)),
        ],
      ),
      body: Column(
        children: [
          // Driver Status Header
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Row(
              children: [
                Switch(value: true, onChanged: (v) {}),
                Text('متصل الآن', style: GoogleFonts.alexandria(color: Colors.green, fontWeight: FontWeight.bold)),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('أهلاً، محمد الكبسي', style: GoogleFonts.alexandria(fontWeight: FontWeight.bold)),
                    Text('وايت متوسط (6000 لتر)', style: GoogleFonts.alexandria(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const SizedBox(width: 15),
                const CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage('https://via.placeholder.com/150'),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 10),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('الطلبات الجديدة (قريبة منك)', style: GoogleFonts.alexandria(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          
          // Orders List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: 3,
              itemBuilder: (context, index) {
                return _buildOrderCard(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                child: Text('9,000 ريال', style: GoogleFonts.alexandria(color: Colors.blue, fontWeight: FontWeight.bold)),
              ),
              const Spacer(),
              Text('طلب وايت متوسط', style: GoogleFonts.alexandria(fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(height: 25),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16, color: Colors.grey),
              const SizedBox(width: 5),
              Text('منذ 5 دقائق', style: GoogleFonts.alexandria(fontSize: 12, color: Colors.grey)),
              const Spacer(),
              Text('حي الروضة - شارع الأربعين', style: GoogleFonts.alexandria()),
              const SizedBox(width: 8),
              const Icon(Icons.location_on, color: Colors.red, size: 18),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    foregroundColor: Colors.red,
                    shape: BorderRadius.circular(10),
                  ),
                  child: Text('رفض', style: GoogleFonts.alexandria()),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: BorderRadius.circular(10),
                  ),
                  child: Text('قبول الطلب', style: GoogleFonts.alexandria()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
