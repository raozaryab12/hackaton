import 'package:ewallet/widget/transactiontile.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Report"),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_2), label: "Scan"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: Column(
        children: [
          _buildHeader(context),
          _buildActionButtons(),
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 200,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6C3CE9), Color(0xFF5A2ED6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 16,
          left: 16,
          right: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top bar
            Row(
              children: [
                const Text(
                  'CashEase',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.star, color: Colors.yellow, size: 16),
                      SizedBox(width: 6),
                      Text(
                        '1,972 Points',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Your Balance',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              'Rp 24.321.900',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(
                              Icons.visibility_off,
                              color: Colors.white54,
                              size: 18,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // const CircleAvatar(
                  //   radius: 26,
                  //   backgroundImage: AssetImage(
                  //       'assets/images/img1.jpg'),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        margin: const EdgeInsets.only(top: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _ActionButton(
                icon: Icons.share, label: 'Transfer'
                ),
              _ActionButton(
                icon: Icons.account_balance_wallet,
                label: 'Top Up',
              ),
              _ActionButton(icon: Icons.payments, label: 'Withdraw'),
              _ActionButton(icon: Icons.more_horiz, label: 'More'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Send Again',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text('See all →', style: TextStyle(color: Colors.lightGreen)),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                _AddNewCard(),
                SizedBox(width: 12),
                _ContactCard(
                  name: 'Alexandria',
                  imgUrl:
                      'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Z2lybCUyMGltYWdlfGVufDB8fDB8fHww',
                ),
                SizedBox(width: 12),
                _ContactCard(
                  name: 'Immanuel',
                  imgUrl:
                      'https://images.unsplash.com/photo-1696484958150-ae2a11fd0449?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Y2hpbmVzJTIwYm95JTIwaW1hZ2V8ZW58MHx8MHx8fDA%3D',
                ),
                SizedBox(width: 12),
                _ContactCard(
                  name: 'Kayshania',
                  imgUrl:
                      'https://images.unsplash.com/photo-1579865346865-9223701ba92e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8Z2lybCUyMGltYWdlfGVufDB8fDB8fHww',
                ),
                SizedBox(width: 12),
                _ContactCard(
                  name: 'ibraham',
                  imgUrl:
                      'https://images.unsplash.com/photo-1553470370-9c6ac1f8fc9d?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTJ8fGNoaW5lc2UlMjBib3klMjBpbWFnZXxlbnwwfHwwfHx8MA%3D%3D',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Transactions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Latest Transaction',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text('See all →', style: TextStyle(color: Colors.lightGreen)),
            ],
          ),
          const SizedBox(height: 8),
          const TransactionTile(
            title: 'Transfer',
            sub: 'Yesterday • 19:12',
            amount: '-Rp 600.000',
            // isCredit: false,
          ),
          const Divider(),
          const TransactionTile(
            title: 'Top Up',
            sub: 'May 29, 2023 • 19:12',
            amount: '+Rp 260.000',
            // isCredit: true,
          ),
          const Divider(),
          const TransactionTile(
            title: 'Internet',
            sub: 'May 16, 2023 • 17:34',
            amount: '-Rp 350.000',
            // isCredit: false,
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: Colors.purple[50],
          shape: const CircleBorder(),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Icon(icon, color: Colors.purple),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _AddNewCard extends StatelessWidget {
  const _AddNewCard();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.purple.withOpacity(0.14)),
          ),
          child:  Center(
            child: Image.asset(
             "assets/images/btn-add.png",color: Colors.purple)),
        ),
        const SizedBox(height: 8),
        const Text('Add New', style: TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _ContactCard extends StatelessWidget {
  final String name;
  final String imgUrl;
  const _ContactCard({required this.name, required this.imgUrl});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          child: Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              image: DecorationImage(
                image: NetworkImage(imgUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 72,
          child: Text(
            name,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }
}
