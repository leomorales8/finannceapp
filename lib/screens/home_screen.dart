import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';
import '../widgets/grid_menu_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Coffee Shop', '-Rp35.000', 'Food'),
      TransactionModel('Grab Ride', '-Rp25.000', 'Travel'),
      TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Event'),
      TransactionModel('Salary', '+Rp5.000.000', 'Income'),
    ];

    final cards = [
      const AtmCard(
        bankName: 'Bank BRI',
        cardNumber: '**** 2345',
        balance: 'Rp12.500.000',
        color1: Color(0xFF227AFF),
        color2: Color(0xFF5A5A5A),
      ),
      const AtmCard(
        bankName: 'Bank BCA',
        cardNumber: '**** 1234',
        balance: 'Rp20.000.000',
        color1: Color(0xFF227AFF),
        color2: Color(0xFFD0D0D0),
      ),
      const AtmCard(
        bankName: 'Bank Mandiri',
        cardNumber: '**** 3488',
        balance: 'Rp10.500.000',
        color1: Color(0xFF0AB2E8),
        color2: Color(0xFFEA7200),
      ),
      const AtmCard(
        bankName: 'Sea Bank',
        cardNumber: '**** 8768',
        balance: 'Rp5.350.000',
        color1: Colors.orange,
        color2: Color(0xFFADADAD),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FE),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text('Finance Mate 🏦', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Hello, Raihan 👋',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text('Welcome back to your finance dashboard',
                        style: TextStyle(fontSize: 14, color: Colors.black54)),
                  ],
                ),
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage('assets/reyy.jpg'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Total Balance',
                      style: TextStyle(fontSize: 16, color: Colors.black54)),
                  Text('Rp48.350.000',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      )),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'My Cards 💳',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),

            Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade50, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: cards.map((card) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Transform.scale(
                        scale: 0.93, 
                        child: card,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 28),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                children: const [
                  GridMenuItem(icon: Icons.health_and_safety, label: 'Health'),
                  GridMenuItem(icon: Icons.travel_explore, label: 'Travel'),
                  GridMenuItem(icon: Icons.fastfood, label: 'Food'),
                  GridMenuItem(icon: Icons.event, label: 'Event'),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              padding: const EdgeInsets.all(8),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: transactions.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  return TransactionItem(transaction: transactions[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
