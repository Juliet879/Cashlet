import 'package:flutter/material.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WallState();
}

class _WallState extends State<WalletPage> {
  bool? isChecked = false;
  bool autoSave = false;
  String? selectedCurrency = 'Ksh';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: <Widget>[
            Text('My Savings Account', style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            DropdownButton(
              value: selectedCurrency,
              hint: Text('Select Currency'),
              isExpanded: true,
              items: [
                DropdownMenuItem(value: 'Ksh', child: Text('Currency Ksh')),
                DropdownMenuItem(value: 'USD', child: Text('Currency USD')),
                DropdownMenuItem(value: 'EUR', child: Text('Currency EUR')),
                DropdownMenuItem(value: 'GBP', child: Text('Currency GBP')),
                DropdownMenuItem(value: 'JPY', child: Text('Currency JPY')),
                DropdownMenuItem(value: 'CAD', child: Text('Currency CAD')),
                DropdownMenuItem(value: 'AUD', child: Text('Currency AUD')),
                DropdownMenuItem(value: 'CNY', child: Text('Currency CNY')),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCurrency = value;
                });
              },
            ),
            TextField(
              decoration: InputDecoration(
                labelText: 'Enter Amount Ksh..',
                border: UnderlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            SwitchListTile.adaptive(
              title: Text('Auto Save'),
              value: autoSave,
              onChanged: (value) {
                setState(() {
                  autoSave = value;
                });
              },
            ),
            SizedBox(height: 20),
            TextButton(
              child: Text('I agree to the terms and conditions'),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text('Terms and Conditions'),
                      content: Text(
                        'Please read and accept the terms and conditions.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('OK'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            SizedBox(height: 35),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color.fromARGB(123, 223, 64, 251),
                foregroundColor: Colors.white,
                textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              child: Text('Save Amount'),
            ),
          ],
        ),
      ),
    );
  }
}
