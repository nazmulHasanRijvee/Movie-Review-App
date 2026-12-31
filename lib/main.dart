import 'package:flutter/material.dart';

import 'movie_app.dart';
import 'src/core/bootstrap.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await bootstrap();
  
  runApp(const MovieApp());
}
