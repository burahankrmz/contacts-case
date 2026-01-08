import 'dart:async';

import 'package:contacts/app.dart';
import 'package:contacts/di/injector.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

Future<void> main() async{
  runZonedGuarded(() async {
    await ScreenUtil.ensureScreenSize();
    WidgetsFlutterBinding.ensureInitialized();
    await Hive.initFlutter();

    Hive.registerAdapter(ContactUserAdapter());
    await initializeDependencies();
    runApp(const MainApp());
  }, (error, stackTrace) {
    debugPrint("$error $stackTrace");
  });
}
