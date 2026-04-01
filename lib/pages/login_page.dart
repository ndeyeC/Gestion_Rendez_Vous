import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'registration_form_page.dart';
import 'home_page.dart';
import '../widgets/asset_fallback.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  bool _obscure = true;
  String? _error;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _signInWithGoogle() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final auth = Provider.of<AuthService>(context, listen: false);
    try {
      final user = await auth.signInWithGoogle();
      if (user != null) {
        if (mounted) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const HomePage()), 
            (r) => false,
          );
        }
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _signInWithEmail() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    final auth = Provider.of<AuthService>(context, listen: false);
    try {
      final user = await auth.signInWithEmail(
        email: _emailCtrl.text.trim(), 
        password: _passCtrl.text,
      );
      
      if (user != null && mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const HomePage()), 
          (r) => false,
        );
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 96,
                    child: AssetImageWithFallback(
                      assetPath: 'assets/images/logo.jpeg',
                      fit: BoxFit.contain,
                      height: 96,
                      fallback: const FlutterLogo(size: 96),
                    ),
                  ),
                  const SizedBox(height: 18),

                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.email_outlined),
                            labelText: 'Email',
                            filled: true,
                            fillColor: Colors.white,
                            border: UnderlineInputBorder(),
                          ),
                          validator: (v) => (v == null || !v.contains('@')) 
                              ? 'Entrez un email valide' 
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _passCtrl,
                          obscureText: _obscure,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.lock_outline),
                            labelText: 'Password',
                            hintText: 'Enter password',
                            border: const UnderlineInputBorder(),
                            suffixIcon: IconButton(
                              icon: Icon(_obscure 
                                  ? Icons.visibility_off 
                                  : Icons.visibility),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          ),
                          validator: (v) => (v == null || v.length < 6) 
                              ? 'Mot de passe trop court' 
                              : null,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),
                  if (_error != null) ...[
                    Text(
                      _error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 8),
                  ],

                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0EA67B),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: _loading ? null : _signInWithEmail,
                      child: _loading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'Sign In',
                              style: TextStyle(fontSize: 16, color: Colors.white),
                            ),
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),

                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text('Or Sign in with'),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _SocialButton(
                        icon: Icons.facebook,
                        bg: const Color(0xFF3b5998),
                        onTap: () {},
                      ),
                      _SocialButton(
                        iconAsset: 'assets/images/google.jpg',
                        bg: Colors.white,
                        border: true,
                        onTap: _signInWithGoogle,
                      ),
                      _SocialButton(
                        icon: Icons.alternate_email,
                        bg: Colors.white,
                        border: true,
                        onTap: () {},
                      ),
                      _SocialButton(
                        icon: Icons.camera_alt,
                        bg: Colors.white,
                        border: true,
                        onTap: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Haven't any account? ",
                        style: TextStyle(color: Colors.black54),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RegistrationFormPage(),
                          ),
                        ),
                        child: const Text(
                          'Create account',
                          style: TextStyle(
                            color: Color(0xFF0EA67B),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData? icon;
  final String? iconAsset;
  final Color bg;
  final bool border;
  final VoidCallback onTap;

  const _SocialButton({
    this.icon,
    this.iconAsset,
    required this.bg,
    this.border = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(8),
          border: border ? Border.all(color: Colors.grey.shade300) : null,
        ),
        child: Center(
          child: icon != null
              ? Icon(
                  icon,
                  color: bg == Colors.white ? Colors.black54 : Colors.white,
                )
              : (iconAsset != null
                  ? AssetImageWithFallback(
                      assetPath: iconAsset!,
                      width: 22,
                      height: 22,
                      fit: BoxFit.contain,
                      fallback: const Icon(Icons.language),
                    )
                  : const SizedBox()),
        ),
      ),
    );
  }
}