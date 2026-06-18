import 'package:chipbook/scripts/cargar_libros.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'scripts/cargar_libros.dart';

import 'app.dart';
import 'firebase_options.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await cargarLibrosIniciales();

  runApp(const ChipBookApp());
}