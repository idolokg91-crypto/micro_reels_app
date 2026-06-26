import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    await Supabase.instance.client.auth.signOut();
    if (context.mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const AuthScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    final userEmail = supabase.auth.currentUser?.email ?? 'Invitado';
    final username = userEmail.split('@')[0];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: () => _signOut(context)),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 32),
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.blueAccent,
            child: Text(username[0].toUpperCase(), style: const TextStyle(fontSize: 40, color: Colors.white)),
          ),
          const SizedBox(height: 16),
          Text('@$username', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(userEmail, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          const Divider(),
          const Expanded(
            child: Center(
              child: Text('Tus videos cargados aparecerán indexados aquí en cuadrícula.'),
            ),
          )
        ],
      ),
    );
  }
}
