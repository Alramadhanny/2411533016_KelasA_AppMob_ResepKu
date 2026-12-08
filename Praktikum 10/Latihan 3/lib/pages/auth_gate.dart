import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resepku/providers/favorite_provider.dart';
import 'package:resepku/pages/home_page.dart';
import 'package:resepku/pages/login_page.dart';
import 'package:resepku/services/auth_service.dart';

/// Menentukan halaman pertama berdasarkan status login.
/// Tidak ada Navigator.push: saat status berubah, StreamBuilder
/// melakukan build ulang dan menampilkan halaman yang sesuai.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  // Stream dibuat SEKALI di initState, sama seperti Future pada P11
  late final Stream<String?> _authStream;
  String? _lastEmail;

  @override
  void initState() {
    super.initState();
    _authStream = context.read<AuthService>().authStateChanges();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String?>(
      stream: _authStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final email = snapshot.data;
        // Latihan 3: favorit di Firestore milik akun. Kalau akun berganti,
        // muat ulang favorit akun yang baru masuk (kalau tidak, favorit
        // akun lama masih tampil di memori).
        if (email != _lastEmail) {
          _lastEmail = email;
          if (email != null) {
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => context.read<FavoriteProvider>().load(),
            );
          }
        }
        return email == null ? const LoginPage() : const HomePage();
      },
    );
  }
}
