import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tracking_screen.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int _selectedTruckIndex = 1; // Default to medium truck
  String _selectedPayment = 'Cash';

  final List<Map<String, dynamic>> truckTypes = [
    {"id": 1, "name": "وايت صغير", "capacity": "3000 لتر", "price": 5000, "icon": Icons.local_shipping_outlined},
    {"id": 2, "name": "وايت متوسط", "capacity": "6000 لتر", "price": 9000, "icon": Icons.local_shipping},
    {"id": 3, "name": "وايت كبير", "capacity": "12000 لتر", "price": 16000, "icon": Icons.rv_hookup},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('طلب وايت جديد', style: GoogleFonts.alexandria()),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'اختر حجم الوايت المناسب',
                style: GoogleFonts.alexandria(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              
              // Truck Type Selection
              Column(
                children: truckTypes.map((truck) {
                  bool isSelected = truck['id'] == _selectedTruckIndex;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedTruckIndex = truck['id']),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.grey[50],
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: isSelected ? Colors.blue : Colors.grey[200]!,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(
                            '${truck['price']} ريال',
                            style: GoogleFonts.alexandria(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                truck['name'],
                                style: GoogleFonts.alexandria(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                truck['capacity'],
                                style: GoogleFonts.alexandria(fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                          const SizedBox(width: 15),
                          Icon(truck['icon'], size: 40, color: isSelected ? Colors.blue : Colors.grey),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 25),
              Text(
                'موقع التوصيل (الحارة)',
                style: GoogleFonts.alexandria(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: 'مثال: حي الروضة - حارة السلام',
                  prefixIcon: const Icon(Icons.location_on, color: Colors.red),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              
              const SizedBox(height: 25),
              Text(
                'طريقة الدفع',
                style: GoogleFonts.alexandria(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _buildPaymentOption('الكريمي', Icons.account_balance, 'Karimi'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildPaymentOption('محفظة', Icons.account_balance_wallet, 'Wallet'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildPaymentOption('كاش', Icons.money, 'Cash'),
                  ),
                ],
              ),
              
              const SizedBox(height: 40),
              
              // Confirm Button
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    _showSuccessDialog();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: BorderRadius.circular(15),
                    elevation: 5,
                  ),
                  child: Text(
                    'تأكيد الطلب الآن',
                    style: GoogleFonts.alexandria(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String title, IconData icon, String value) {
    bool isSelected = _selectedPayment == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.blue),
            const SizedBox(height: 5),
            Text(
              title,
              style: GoogleFonts.alexandria(
                fontSize: 12,
                color: isSelected ? Colors.white : Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSuccessDialog() {
    // Simulation: Check internet
    bool hasInternet = true; // In a real app, use connectivity_plus
    
    if (!hasInternet) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ضعف في الإنترنت.. تم إرسال الطلب عبر SMS لضمان الخدمة'))
      );
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 20),
            Text(
              'تم إرسال طلبك بنجاح!',
              style: GoogleFonts.alexandria(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'سيقوم أقرب سائق بالتواصل معك قريباً',
              textAlign: TextAlign.center,
              style: GoogleFonts.alexandria(fontSize: 14),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TrackingScreen()),
                );
              },
              child: const Text('تتبع الطلب الآن'),
            ),
          ],
        ),
      ),
    );
  }
}
