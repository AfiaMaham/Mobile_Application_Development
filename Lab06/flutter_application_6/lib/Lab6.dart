import 'package:flutter/material.dart';

class Lab6 extends StatelessWidget {
  final bool isDark;
  final VoidCallback toggleTheme;

  const Lab6({Key? key, required this.isDark, required this.toggleTheme}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lab No 6"),
        actions: [
          Switch(
            value: isDark,
            onChanged: (value) {
              toggleTheme();
              }
          )
        ],
      ),
      body: Column(
          children: [
            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor"
              "incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis"
              "nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat."
               "Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore "
               "eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt"
               " in culpa qui officia deserunt mollit anim id est laborum.",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  "Random card for testing",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Random Button"),
            ),
          ],
        ),
     
    );
  }
}