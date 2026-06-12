import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الاشتراكات الشهرية', style: GoogleFonts.alexandria()),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'اشترك الآن ووفر أكثر',
                style: GoogleFonts.alexandria(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
              ),
              const SizedBox(height: 10),
              Text(
                'احصل على وايت ماء بشكل دوري منتظم دون الحاجة للطلب كل مرة',
                style: GoogleFonts.alexandria(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              
              _buildPlanCard(
                context,
                'خطة العائلات',
                'وايت متوسط كل أسبوع',
                '32,000 ريال شهرياً',
                Colors.blue,
              ),
              const SizedBox(height: 20),
              _buildPlanCard(
                context,
                'خطة العمارات',
                'وايت كبير مرتين أسبوعياً',
                '120,000 ريال شهرياً',
                Colors.orange,
              ),
              const SizedBox(height: 20),
              _buildPlanCard(
                context,
                'خطة المساجد',
                'وايت كبير يوم بعد يوم',
                'خصم 50% للأعمال الخيرية',
                Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard(BuildContext context, String title, String detail, String price, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
                child: Text('اشترك', style: GoogleFonts.alexandria(color: Colors.white, fontSize: 12)),
              ),
              Text(title, style: GoogleFonts.alexandria(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
          const SizedBox(height: 10),
          Text(detail, style: GoogleFonts.alexandria(fontSize: 14)),
          const Divider(height: 30),
          Text(price, style: GoogleFonts.alexandria(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    );
  }
}
