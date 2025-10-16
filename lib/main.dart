import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MaterialApp(
      title: 'Minimal Flutter App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Builder(
        builder: (context) {
          // ===== LOGIN PAGE =====
          return Scaffold(
            appBar: AppBar(title: const Text('Login Page')),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const TextField(
                    decoration: InputDecoration(labelText: 'Email'),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(labelText: 'Password'),
                    obscureText: true,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      // ===== DASHBOARD PAGE =====
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) {
                            final items = List.generate(5, (i) => 'Item ${i + 1}');
                            return Builder(
                              builder: (dashboardContext) {
                                return Scaffold(
                                  appBar: AppBar(title: const Text('Dashboard')),
                                  body: ListView.builder(
                                    itemCount: items.length,
                                    itemBuilder: (_, index) => ListTile(
                                      leading: const Icon(Icons.list),
                                      title: Text(items[index]),
                                      onTap: () {
                                        // ===== PROFILE PAGE =====
                                        Navigator.push(
                                          dashboardContext,
                                          MaterialPageRoute(
                                            builder: (_) => Scaffold(
                                              appBar: AppBar(title: const Text('Profile')),
                                              body: Center(
                                                child: Text(
                                                  'Profile of ${items[index]}',
                                                  style: const TextStyle(fontSize: 24),
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      );
                    },
                    child: const Text('Login'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}
