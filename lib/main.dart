import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/app/app.dart';
import 'core/app/di.dart' as di;
import 'core/networking/api_services.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await di.init();
  ApiServices.init();

  runApp(
    ScreenUtilInit(
      designSize: const Size(428, 994),
      builder: (context, child) {
        return MyApp();
      },
    ),
  );
}
