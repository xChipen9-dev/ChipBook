import 'package:cloud_firestore/cloud_firestore.dart';

class NewsletterServicio {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String?> suscribirEmail(String email) async {
    final emailLimpio = email.trim().toLowerCase();

    if (emailLimpio.isEmpty) {
      return 'Introduce un correo electrónico';
    }

    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(emailLimpio)) {
      return 'Introduce un correo válido';
    }

    final existing = await _firestore
        .collection('newsletter')
        .where('email', isEqualTo: emailLimpio)
        .limit(1)
        .get();

    if (existing.docs.isNotEmpty) {
      return 'Este correo ya está suscrito';
    }

    await _firestore.collection('newsletter').add({
      'email': emailLimpio,
      'fechaAlta': FieldValue.serverTimestamp(),
    });

    return null;
  }
}