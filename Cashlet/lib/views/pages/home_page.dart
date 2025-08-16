import 'package:first_app/data/constants.dart';
import 'package:first_app/views/pages/budget_page.dart';
import 'package:first_app/views/pages/transactions_page.dart';
import 'package:first_app/views/pages/wallet_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      isDark
                          ? 'assets/images/card_dark.webp'
                          : 'assets/images/card.webp',
                      width: double.infinity,
                      color: isDark
                          ? Colors.black.withOpacity(0.3)
                          : const Color.fromARGB(
                              206,
                              189,
                              103,
                              5,
                            ).withOpacity(0.2),
                      colorBlendMode: BlendMode.lighten,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Row(
                      children: [
                        Icon(Icons.wallet, color: Colors.white, size: 16),
                        SizedBox(width: 5),
                        Text(
                          'Cashlet',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 30,
                    top: 100,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Balance',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                        Text(
                          '54 457 USD',
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionCard(Icons.add, 'Save', context, WalletPage()),
                  _buildActionCard(Icons.arrow_circle_up, 'Withdrew', context, WalletPage()),
                  _buildActionCard(Icons.pie_chart, 'Budget', context, BudgetPage()),
                  _buildActionCard(Icons.list_alt, 'Transactions', context, TransactionsPage()),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(
    IconData icon,
    String label,
    BuildContext context,
    Widget destinationPage,
  ) {
    return SizedBox(
      width: 80,
      height: 100,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destinationPage),
          );
        },
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.deepPurple, size: 20),
                SizedBox(height: 10),
                Text(label, style: KTextStyle.descriptionTextStyle),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
