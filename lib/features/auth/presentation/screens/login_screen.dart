import 'package:code_snap/core/widget/logo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isAuthenticating = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<User?> signInWithGoogle() async {
    setState(() {
      _isAuthenticating = true;
    });
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken, idToken: googleAuth.idToken);

      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);

      return userCredential.user;
    } on FirebaseException catch (e) {
      setState(() {
        _isAuthenticating = false;
      });
      switch (e.code) {
        case 'account-exists-with-different-credential':
          errorSnackBar('Account registered in another way.');
        case 'invalid-credential':
          errorSnackBar('Incorrect login data.');
        default:
          errorSnackBar('An unexpected error occurred.');
      }
    } catch (e) {
      setState(() {
        _isAuthenticating = false;
      });
      errorSnackBar('Check out the internet connection.');
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme color = Theme.of(context).colorScheme;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: Center(
            child: Column(
              children: [
                const SizedBox(width: 150, child: Logo(position: 0)),
                const SizedBox(height: 20),
                // Card(
                //   child: Padding(
                //     padding: const EdgeInsets.all(20),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Column(
                //           crossAxisAlignment: CrossAxisAlignment.start,
                //           children: [
                //             Container(
                //               padding: const EdgeInsets.symmetric(
                //                   horizontal: 8, vertical: 2),
                //               decoration: BoxDecoration(
                //                   borderRadius: BorderRadius.circular(15),
                //                   color: color.secondary.withOpacity(0.2)),
                //               child: Text(
                //                 'New Arrival'.toUpperCase(),
                //                 style: TextStyle(
                //                     fontSize: 12, color: color.secondary),
                //               ),
                //             ),
                //             const SizedBox(height: 16),
                //             const Text(
                //               'Premium\nHardware Only.',
                //               style: TextStyle(
                //                   fontSize: 18, fontWeight: FontWeight.w500),
                //             )
                //           ],
                //         ),
                //         Container(
                //           padding: const EdgeInsets.all(20),
                //           decoration: BoxDecoration(
                //               color: color.onSurface.withOpacity(0.1),
                //               borderRadius: BorderRadius.circular(12)),
                //           child: const Icon(
                //             color: Color(0xFF00236F),
                //             Icons.laptop_mac,
                //             size: 40,
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
                const SizedBox(height: 25),
                const Text(
                  'Welcome',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  'Sign in to continue'.toUpperCase(),
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color.surface,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 16),
                  ),
                  onPressed: () async {
                    User? user = await signInWithGoogle();
                    if (user != null) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Done')));
                      }
                    }
                  },
                  child: _isAuthenticating
                      ? const CircularProgressIndicator()
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              width: 20,
                              height: 20,
                              'asset/images/google.png',
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Continue with Google',
                              style: TextStyle(color: color.onSurface),
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 25),
                Card(
                  child: Row(children: [
                    Container(
                      width: 10,
                      height: 100,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.2),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        '"The Digital Architect builds not just for utility, but for the clarity of thought."',
                      ),
                    )
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> errorSnackBar(
      String messenger) {
    ScaffoldMessenger.of(context).clearSnackBars();
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(messenger),
      backgroundColor: Theme.of(context).colorScheme.error,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ));
  }
}
