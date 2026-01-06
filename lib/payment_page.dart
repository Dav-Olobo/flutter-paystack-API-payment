import 'package:flutter/material.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<StatefulWidget> createState() => _PaymentPageState();
}
 
 class _PaymentPageState extends State<PaymentPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController amountController = TextEditingController();
  TextEditingController emailController = TextEditingController();  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Page'),
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
          children: [
            TextFormField(
              controller: amountController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an amount';
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Amount',
                prefixText: 'NGN ',
                hintText: '100.00',
                border: OutlineInputBorder(),
              ),
            ),

            TextFormField(
              controller: emailController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                return null;
              },
              decoration: const InputDecoration(
                hintText: 'you@example.com',
                labelText: 'Email',
                border: OutlineInputBorder()
              ),
            ),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Make Payment'),
              ),
            ],
            ),
          ),
        ),
      );
    }
  }