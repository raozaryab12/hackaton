import 'package:flutter/material.dart';

class TransactionTile extends StatelessWidget {
  final String title;
  final String sub;
  final String amount;
  // final bool isCredit;

  const TransactionTile({
    super.key,
    required this.title,
    required this.sub,
    required this.amount,
    // required this.isCredit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        // backgroundImage: Image.asset(name),
        // backgroundColor: isCredit ? Colors.green[50] : Colors.red[50],
        backgroundColor: Colors.green[50],
        // child: Image.asset("assets/images/topup.png"),
        // child: Icon(
          // isCredit ? Icons.add : Icons.send,
          // color: isCredit ? Colors.green : Colors.red,
        // ),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        sub,
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
      trailing: Text(
        amount,
        style: TextStyle(
          // color: isCredit ? Colors.green : Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
