import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:p8/models/theme_provider.dart';
import 'package:p8/models/user_provider.dart';

class ThemeSetting extends StatelessWidget {
  ThemeSetting({super.key});

  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Tema & Pengguna'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Tema Gelap'),
                Switch(
                  value: themeProvider.isDarkMode, 
                  onChanged: (value) {
                    Provider.of<ThemeProvider>(context, listen: false)
                        .toggleTheme(value);
                  },
                )
              ],
            ),

            const SizedBox(height: 30),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Masukkan Nama',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  userProvider.addUser(nameController.text);
                  nameController.clear();
                }
              },
              child: const Text("Simpan Nama"),
            ),

            const SizedBox(height: 20),

            const Text(
              "Daftar Nama:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: userProvider.users.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(userProvider.users[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}