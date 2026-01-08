import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<ContactsCubit>(
              lazy: false,
              create: (context) => ContactsCubit()..init(),
            ),
          ],
          child: MaterialApp.router(
            routerConfig: AppRouter.instance.goRouter(),
            scaffoldMessengerKey: AppRouter.scaffoldMessengerKey,
            theme: ThemeData(
              scaffoldBackgroundColor: ColorPalette.gray50,
              textTheme: GoogleFonts.mulishTextTheme(),
            ),
          ),
        );
      },
    );
  }
}
