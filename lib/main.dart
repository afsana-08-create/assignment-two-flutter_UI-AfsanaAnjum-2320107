import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Assignment 2 UI',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _pages = const [
    HomePage(),
    ReportsPage(),
    CardsPage(),
    ProfilePage(),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTap(int index) {
    setState(() => _currentIndex = index);
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: _pages,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF5B57F2),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.insert_chart_outlined_rounded),
            label: "Reports",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card_outlined),
            label: "Cards",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class AppHeader extends StatelessWidget {
  final String studentName;

  const AppHeader({super.key, required this.studentName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 18,
          backgroundColor: Color(0xFF5B57F2),
          child: Text(
            "S",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome back,",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
              Text(
                studentName,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.notifications_none),
            ),
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            AppHeader(studentName: "AFSANA ANJUM"),
            SizedBox(height: 18),
            BalanceCard(),
            SizedBox(height: 16),
            ActionButtonsRow(),
            SizedBox(height: 18),
            SectionHeader(title: "Recent Transactions"),
            SizedBox(height: 12),
            TransactionTile(
              title: "Netflix Subscription",
              subtitle: "Entertainment · Today",
              amount: "-\$19.99",
              amountColor: Colors.red,
              icon: Icons.movie_creation_outlined,
            ),
            SizedBox(height: 10),
            TransactionTile(
              title: "Coffee Shop",
              subtitle: "Food & Drink · Today",
              amount: "-\$4.50",
              amountColor: Colors.red,
              icon: Icons.coffee_outlined,
            ),
            SizedBox(height: 10),
            TransactionTile(
              title: "Salary Deposit",
              subtitle: "Income · Yesterday",
              amount: "+\$3500.00",
              amountColor: Colors.green,
              icon: Icons.account_balance_wallet_outlined,
            ),
            SizedBox(height: 10),
            TransactionTile(
              title: "Grocery Store",
              subtitle: "Shopping · Yesterday",
              amount: "-\$55.80",
              amountColor: Colors.red,
              icon: Icons.shopping_cart_outlined,
            ),
            SizedBox(height: 10),
            TransactionTile(
              title: "Amazon Purchase",
              subtitle: "Shopping · 2 days ago",
              amount: "-\$120.45",
              amountColor: Colors.red,
              icon: Icons.local_mall_outlined,
            ),
            SizedBox(height: 14),
          ],
        ),
      ),
    );
  }
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF5B57F2),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5B57F2).withOpacity(0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Total Balance",
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              Spacer(),
              Icon(Icons.credit_card, color: Colors.white)
            ],
          ),
          SizedBox(height: 8),
          Text(
            "\$8,945.32",
            style: TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 18),
          Row(
            children: [
              Text(
                "Savings: \$5,500",
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
              Spacer(),
              Text(
                "Last 30 days: +\$300 →",
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ActionButtonsRow extends StatelessWidget {
  const ActionButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: ActionButton(
            icon: Icons.arrow_upward,
            label: "Transfer",
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ActionButton(
            icon: Icons.info_outline,
            label: "Pay Bills",
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ActionButton(
            icon: Icons.link,
            label: "Invest",
          ),
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFFEAEAFF),
            child: Icon(icon, color: Color(0xFF5B57F2)),
          ),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        const Text(
          "View All",
          style: TextStyle(
            color: Color(0xFF5B57F2),
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }
}

class TransactionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;
  final IconData icon;

  const TransactionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.grey.shade700),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: amountColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            AppHeader(studentName: "AFSANA ANJUM"),
            SizedBox(height: 18),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Monthly Spending Report",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 16),
            ExpenseCard(),
            SizedBox(height: 18),
            SpendingBreakdownCard(),
          ],
        ),
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Total Expenses (Last 30 days)",
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          SizedBox(height: 8),
          Text(
            "-\$1270.00",
            style: TextStyle(
              fontSize: 34,
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            "↑ Up 12% from last month",
            style: TextStyle(
              color: Colors.redAccent,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class SpendingBreakdownCard extends StatelessWidget {
  const SpendingBreakdownCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Spending Breakdown",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 18),
          SpendingItem(
            title: "Food & Drink",
            amount: "\$450.00 (35%)",
            progress: 0.35,
            color: Colors.red,
          ),
          SizedBox(height: 14),
          SpendingItem(
            title: "Shopping",
            amount: "\$320.00 (25%)",
            progress: 0.25,
            color: Colors.deepPurple,
          ),
          SizedBox(height: 14),
          SpendingItem(
            title: "Housing",
            amount: "\$280.00 (22%)",
            progress: 0.22,
            color: Colors.amber,
          ),
          SizedBox(height: 14),
          SpendingItem(
            title: "Transport",
            amount: "\$150.00 (12%)",
            progress: 0.12,
            color: Colors.green,
          ),
          SizedBox(height: 14),
          SpendingItem(
            title: "Other",
            amount: "\$70.00 (6%)",
            progress: 0.06,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}

class SpendingItem extends StatelessWidget {
  final String title;
  final String amount;
  final double progress;
  final Color color;

  const SpendingItem({
    super.key,
    required this.title,
    required this.amount,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
            const Spacer(),
            Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: const Color(0xFFE8E8EE),
            color: color,
          ),
        ),
      ],
    );
  }
}

class CardsPage extends StatelessWidget {
  const CardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            AppHeader(studentName: "AFSANA ANJUM"),
            SizedBox(height: 18),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "My Cards",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 16),
            DebitCardWidget(),
            SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: SmallCardAction(
                    icon: Icons.close,
                    label: "Block",
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: SmallCardAction(
                    icon: Icons.credit_card,
                    label: "Details",
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: SmallCardAction(
                    icon: Icons.info_outline,
                    label: "Limit",
                  ),
                ),
              ],
            ),
            SizedBox(height: 22),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Linked Accounts",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 12),
            LinkedAccountTile(),
          ],
        ),
      ),
    );
  }
}

class DebitCardWidget extends StatelessWidget {
  const DebitCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF1C2435), Color(0xFF0A1530)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.sim_card, color: Color(0xFFFFD54F), size: 34),
              Spacer(),
              Text(
                "BANK",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              )
            ],
          ),
          Spacer(),
          Text(
            "4567  ****  ****  1234",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 18),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "CARD HOLDER",
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "AFSANA ANJUM",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "EXPIRES",
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "12/28",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}

class SmallCardAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const SmallCardAction({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFEAEAFF),
            child: Icon(icon, color: const Color(0xFF5B57F2)),
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }
}

class LinkedAccountTile extends StatelessWidget {
  const LinkedAccountTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFEAEAFF),
            child: Text(
              "S",
              style: TextStyle(
                color: Color(0xFF5B57F2),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Shared Savings",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  "\$5,500.00",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey.shade500),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            AppHeader(studentName: "AFSANA ANJUM"),
            SizedBox(height: 18),
            Text(
              "User Profile",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 18),
            CircleAvatar(
              radius: 42,
              backgroundColor: Color(0xFF5B57F2),
              child: Text(
                "SN",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 24),
            ProfileInfoCard(
              label: "Name",
              value: "AFSANA ANJUM",
            ),
            SizedBox(height: 12),
            ProfileInfoCard(
              label: "Student ID",
              value: "2320107",
            ),
            SizedBox(height: 12),
            ProfileInfoCard(
              label: "Email",
              value: "afsana.anjum@iub.edu.bd",
            ),
            SizedBox(height: 18),
            BioCard(),
          ],
        ),
      ),
    );
  }
}

class ProfileInfoCard extends StatelessWidget {
  final String label;
  final String value;

  const ProfileInfoCard({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}

class BioCard extends StatelessWidget {
  const BioCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Bio / Story",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "I'm currently focusing on improving my design and development skills while balancing academic work. I enjoy learning new technologies, creating user-friendly interfaces, and working on creative projects that help me grow personally and professionally.",
            style: TextStyle(
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}