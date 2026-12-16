import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  static Future<User?> registerUserWithEmailAndPassword(
    String email,
    String password,
    String displayName,
  ) async {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    await userCredential.user?.updateDisplayName(displayName);
    await userCredential.user?.sendEmailVerification();
    return userCredential.user;
  }

  static Future<User?> loginWithEmailAndPassword(
    String email,
    String password,
  ) async {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    return userCredential.user;
  }

  static Future<User?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithCredential(credential);
    return userCredential.user;
  }

  static bool isUserLoggedIn() {
    return FirebaseAuth.instance.currentUser != null;
  }

  static String get userName =>
      FirebaseAuth.instance.currentUser?.displayName ?? "";
  static String get email => FirebaseAuth.instance.currentUser?.email ?? "";
  static String get userId => FirebaseAuth.instance.currentUser?.uid ?? "";
  static Future<void> logOut() async {
    GoogleSignIn().signOut();
    await FirebaseAuth.instance.signOut();
  }
}
