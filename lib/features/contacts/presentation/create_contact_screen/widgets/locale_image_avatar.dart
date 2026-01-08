// import 'dart:typed_data';

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class LocaleImageAvatar extends StatelessWidget {
//   final Color dominantColor;
//   final Uint8List imageBytes;
//   const LocaleImageAvatar({
//     super.key,
//     required this.dominantColor,
//     required this.imageBytes,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         boxShadow: [
//           BoxShadow(
//             color: dominantColor,
//             offset: Offset(0, 0),
//             blurRadius: 65.r,
//             spreadRadius: 0,
//           ),
//         ],
//       ),
//       child: CircleAvatar(
//         radius: 48.r,
//         backgroundColor: Colors.white,
//         foregroundImage: MemoryImage(imageBytes),
//       ),
//     );
//   }
// }
