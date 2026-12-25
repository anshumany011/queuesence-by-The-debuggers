import 'package:flutter/material.dart';
import '../data/store.dart';
import '../theme.dart';
import 'home_shell.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.register});
  final bool register;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late bool register = widget.register;
  final name = TextEditingController(), email = TextEditingController(), password = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  void enter() => Navigator.pushAndRemoveUntil(
      context, MaterialPageRoute(builder: (_) => const HomeShell()), (_) => false);

  void submit() {
    if (register && name.text.trim().isEmpty) return message('Enter your name');
    if (!email.text.contains('@')) return message('Enter your college email');
    if (password.text.length < 6) return message('Password needs at least 6 characters');
    if (register) store.rename(name.text);
    enter();
  }

  Widget field(String label, String hint, TextEditingController c, {bool hide = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: ts(13, FontWeight.w600, muted)),
          const SizedBox(height: 9),
          TextField(
            controller: c,
            obscureText: hide,
            style: ts(16),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: ts(16, FontWeight.w400, muted),
              filled: true,
              fillColor: card,
              contentPadding: const EdgeInsets.all(16),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
            ),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(backgroundColor: bg, leading: const BackButton()),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Text(register ? 'Create account' : 'Welcome back', style: ts(28, FontWeight.w800)),
          const SizedBox(height: 18),
          segmented(const ['Log in', 'Register'], register ? 1 : 0,
              (i) => setState(() => register = i == 1)),
          const SizedBox(height: 26),
          if (register) field('Student name', 'Aditi Rao', name),
          field('College email', 'you@college.edu.in', email),
          field('Password', 'At least 6 characters', password, hide: true),
          if (!register)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () => message('Demo app: password reset is not connected'),
                child: Text('Forgot password?', style: ts(14, bold, blue)),
              ),
            ),
          const SizedBox(height: 22),
          FilledButton(onPressed: submit, child: Text(register ? 'Register' : 'Log in')),
          TextButton(onPressed: enter, child: Text('Dev: Continue as you', style: ts(13, bold, blue))),
        ]),
      );
}
