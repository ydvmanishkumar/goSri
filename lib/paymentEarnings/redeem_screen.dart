import 'package:flutter/material.dart';
import 'package:gosri/paymentEarnings/bank_details_screen.dart';

class RedeemScreen extends StatelessWidget {
  const RedeemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Redeem',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '\$100.023',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const Text('Balance from your last payout 12 Dec 24'),
            const SizedBox(height: 16),
            const Text('Earning Amount  ₹58'),
            const Text('Cash Collected  ₹58'),
            const SizedBox(height: 16),
            const Text('Bank Info:'),
            const Text('Manish Kumar'),
            const Text('Axis Bank Private Ltd'),
            const Text('021 0215 0215 0125 0'),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BankDetailsScreen(),
                    ),
                  ),
              child: const Text('Add your Bank account'),
            ),
          ],
        ),
      ),
    );
  }
}
