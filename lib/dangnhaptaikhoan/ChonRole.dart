// import 'package:flutter/material.dart';
// import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
// import 'package:ungdungonthi/giaodientruongbomon/trangchu/tbm_dashboard.dart';
// import 'package:ungdungonthi/giaodiengiaovien/trangchu/gv_dashboard.dart';



// class ChonRole extends StatefulWidget {

//   const ChonRole({super.key});

//   @override

//   ChonRoleState createState() => ChonRoleState();

// }


// class ChonRoleState extends State<ChonRole> 
// {
//   Widget roleButton(String text, VoidCallback onPressed)
//   {
//     return SizedBox(
//       width: double.infinity,
//       height: 55,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Color(0xFFFFFAD3),
//           foregroundColor: Color(0xFF111827),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(18),
//             side: BorderSide(color: Color(0xFF111827), width: 1),
//           ),
//         ),
//         child: Text(text),
//       ),
//     );
//   }
//   TextStyle style = const TextStyle(fontFamily: 'Montserrat', fontSize: 20.0);
//   @override 
//   Widget build(BuildContext context) 
//   {
//     return Scaffold(
//       body: SafeArea(
//         child: Container(
//           constraints: const BoxConstraints.expand(),
//           color: Color(0xFFFFFFFF),
//           child: Column(children: [
//             Text("Bạn là?", style: style.copyWith(fontSize: 36, fontWeight: FontWeight.bold),),
//             SizedBox(height: 15,),
//             roleButton("Giáo viên", () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => GvDashboard(),
//                   ),
//                 );
//               },
              
//             ),
//           ],)
//         ),
//       ),
//     );
//   }
// }

// // class ChonRoleState extends State<ChonRole> {

// //   @override

// //   Widget build(BuildContext context) {

// //     return Scaffold(

// //       body: SafeArea(

// //         child: Container(

// //           constraints: const BoxConstraints.expand(),

// //           color: Color(0xFFFFFFFF),

// //           child: Column(

// //             crossAxisAlignment: CrossAxisAlignment.start,

// //             children: [

// //               Expanded(

// //                 child: IntrinsicHeight(

// //                   child: Container(

// //                     color: Color(0xFFF6F3F0),

// //                     width: double.infinity,

// //                     height: double.infinity,

// //                     child: SingleChildScrollView(

// //                       padding: const EdgeInsets.only( top: 51),

// //                       child: Column(

// //                         crossAxisAlignment: CrossAxisAlignment.start,

// //                         children: [

// //                           IntrinsicHeight(

// //                             child: Container(

// //                               margin: const EdgeInsets.only( bottom: 36),

// //                               width: double.infinity,

// //                               child: Column(

// //                                 children: [

// //                                   Text(

// //                                     "Bạn là?",

// //                                     style: TextStyle(

// //                                       color: Color(0xFF111827),

// //                                       fontSize: 36,

// //                                       fontWeight: FontWeight.bold,

// //                                     ),

// //                                   ),

// //                                 ]

// //                               ),

// //                             ),

// //                           ),

// //                           IntrinsicHeight(

// //                             child: Container(

// //                               margin: const EdgeInsets.only( bottom: 378, left: 20, right: 20),

// //                               width: double.infinity,

// //                               child: Column(

// //                                 crossAxisAlignment: CrossAxisAlignment.start,

// //                                 children: [

// //                                   InkWell(
// //                                     onTap: () {
// //                                       Navigator.push(
// //                                         context,
// //                                         MaterialPageRoute(
// //                                           builder: (context) => GvDashboard(),
// //                                         ),
// //                                       );
// //                                     },
// //                                     child: 
// //                                   IntrinsicHeight(

// //                                     child: Container(

// //                                       decoration: BoxDecoration(

// //                                         border: Border.all(

// //                                           color: Color(0xFFE5E7EF),

// //                                           width: 1,

// //                                         ),

// //                                         borderRadius: BorderRadius.circular(18),

// //                                         color: Color(0xFFFFFFFF),

// //                                         boxShadow: [

// //                                           BoxShadow(

// //                                             color: Color(0x12252B5C),

// //                                             blurRadius: 24,

// //                                             offset: Offset(0, 8),

// //                                           ),

// //                                         ],

// //                                       ),

// //                                       padding: const EdgeInsets.all(20),

// //                                       margin: const EdgeInsets.only( bottom: 16),

// //                                       width: double.infinity,

// //                                       child: Row(

// //                                         children: [

// //                                           Container(

// //                                             decoration: BoxDecoration(

// //                                               borderRadius: BorderRadius.circular(12),

// //                                             ),

// //                                             margin: const EdgeInsets.only( right: 16),

// //                                             width: 40,

// //                                             height: 40,

// //                                             child: ClipRRect(

// //                                               borderRadius: BorderRadius.circular(12),

// //                                               child: Image.network(

// //                                                 "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/ghkq5uzc_expires_30_days.png",

// //                                                 fit: BoxFit.fill,

// //                                               )

// //                                             )

// //                                           ),

// //                                           Text(
// //                                             "Giáo viên",
// //                                             style: TextStyle(
// //                                               color: Color(0xFF111827),
// //                                               fontSize: 18,
// //                                               fontWeight: FontWeight.bold,
// //                                             ),
// //                                           ),
// //                                           Expanded(

// //                                             child: Container(

// //                                               width: double.infinity,

// //                                               child: SizedBox(),

// //                                             ),

// //                                           ),

// //                                           Container(

// //                                             decoration: BoxDecoration(

// //                                               borderRadius: BorderRadius.circular(18),

// //                                             ),

// //                                             width: 20,

// //                                             height: 21,

// //                                             child: ClipRRect(

// //                                               borderRadius: BorderRadius.circular(18),

// //                                               child: Image.network(

// //                                                 "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/ly6yu701_expires_30_days.png",

// //                                                 fit: BoxFit.fill,

// //                                               )

// //                                             )

// //                                           ),

// //                                         ]

// //                                       ),

// //                                     ),

// //                                   ),
// //                                   ),

// //                                   InkWell(
// //                                     onTap: () {
// //                                       Navigator.push(
// //                                         context,
// //                                         MaterialPageRoute(
// //                                           builder: (context) => TbmDashboard(),
// //                                         ),
// //                                       );
// //                                     },
// //                                     child: 
// //                                   IntrinsicHeight(

// //                                     child: Container(

// //                                       decoration: BoxDecoration(

// //                                         border: Border.all(

// //                                           color: Color(0xFFE5E7EF),

// //                                           width: 1,

// //                                         ),

// //                                         borderRadius: BorderRadius.circular(18),

// //                                         color: Color(0xFFFFFFFF),

// //                                         boxShadow: [

// //                                           BoxShadow(

// //                                             color: Color(0x12252B5C),

// //                                             blurRadius: 24,

// //                                             offset: Offset(0, 8),

// //                                           ),

// //                                         ],

// //                                       ),

// //                                       padding: const EdgeInsets.all(20),

// //                                       margin: const EdgeInsets.only( bottom: 16),

// //                                       width: double.infinity,

// //                                       child: Row(

// //                                         children: [

// //                                           Container(

// //                                             decoration: BoxDecoration(

// //                                               borderRadius: BorderRadius.circular(12),

// //                                             ),

// //                                             margin: const EdgeInsets.only( right: 16),

// //                                             width: 40,

// //                                             height: 40,

// //                                             child: ClipRRect(

// //                                               borderRadius: BorderRadius.circular(12),

// //                                               child: Image.network(

// //                                                 "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/wq0c9npq_expires_30_days.png",

// //                                                 fit: BoxFit.fill,

// //                                               )

// //                                             )

// //                                           ),

// //                                           Text(

// //                                             "Trưởng bộ môn",

// //                                             style: TextStyle(

// //                                               color: Color(0xFF111827),

// //                                               fontSize: 18,

// //                                               fontWeight: FontWeight.bold,

// //                                             ),

// //                                           ),

// //                                           Expanded(

// //                                             child: Container(

// //                                               width: double.infinity,

// //                                               child: SizedBox(),

// //                                             ),

// //                                           ),

// //                                           Container(

// //                                             decoration: BoxDecoration(

// //                                               borderRadius: BorderRadius.circular(18),

// //                                             ),

// //                                             width: 20,

// //                                             height: 20,

// //                                             child: ClipRRect(

// //                                               borderRadius: BorderRadius.circular(18),

// //                                               child: Image.network(

// //                                                 "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/qyvnct1l_expires_30_days.png",

// //                                                 fit: BoxFit.fill,

// //                                               )

// //                                             )

// //                                           ),

// //                                         ]

// //                                       ),

// //                                     ),

// //                                   ),
// //                                   ),

// //                                   InkWell(
// //                                     onTap: () {
// //                                       Navigator.push(
// //                                         context,
// //                                         MaterialPageRoute(
// //                                           builder: (context) => DashboardIPhone13145(),
// //                                         ),
// //                                       );
// //                                     },
// //                                     child: 
// //                                   IntrinsicHeight(

// //                                     child: Container(

// //                                       decoration: BoxDecoration(

// //                                         border: Border.all(

// //                                           color: Color(0xFFE5E7EF),

// //                                           width: 1,

// //                                         ),

// //                                         borderRadius: BorderRadius.circular(18),

// //                                         color: Color(0xFFFFFFFF),

// //                                         boxShadow: [

// //                                           BoxShadow(

// //                                             color: Color(0x12252B5C),

// //                                             blurRadius: 24,

// //                                             offset: Offset(0, 8),

// //                                           ),

// //                                         ],

// //                                       ),

// //                                       padding: const EdgeInsets.all(20),

// //                                       width: double.infinity,

// //                                       child: Row(

// //                                         children: [

// //                                           Container(

// //                                             decoration: BoxDecoration(

// //                                               borderRadius: BorderRadius.circular(12),

// //                                             ),

// //                                             margin: const EdgeInsets.only( right: 16),

// //                                             width: 40,

// //                                             height: 40,

// //                                             child: ClipRRect(

// //                                               borderRadius: BorderRadius.circular(12),

// //                                               child: Image.network(

// //                                                 "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/rsxqgnby_expires_30_days.png",

// //                                                 fit: BoxFit.fill,

// //                                               )

// //                                             )

// //                                           ),

// //                                           Text(

// //                                             "Quản trị viên",

// //                                             style: TextStyle(

// //                                               color: Color(0xFF111827),

// //                                               fontSize: 18,

// //                                               fontWeight: FontWeight.bold,

// //                                             ),

// //                                           ),

// //                                           Expanded(

// //                                             child: Container(

// //                                               width: double.infinity,

// //                                               child: SizedBox(),

// //                                             ),

// //                                           ),

// //                                           Container(

// //                                             decoration: BoxDecoration(

// //                                               borderRadius: BorderRadius.circular(18),

// //                                             ),

// //                                             width: 20,

// //                                             height: 20,

// //                                             child: ClipRRect(

// //                                               borderRadius: BorderRadius.circular(18),

// //                                               child: Image.network(

// //                                                 "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/eqlovayp_expires_30_days.png",

// //                                                 fit: BoxFit.fill,

// //                                               )

// //                                             )

// //                                           ),

// //                                         ]

// //                                       ),

// //                                     ),

// //                                   ),
// //                                   ),

// //                                 ]

// //                               ),

// //                             ),

// //                           ),

// //                           InkWell(
// //                             onTap: (){
// //                               Navigator.pop(context);
// //                             },
// //                             child: 
                            
// //                           Container(

// //                             margin: const EdgeInsets.only( bottom: 31, left: 40),

// //                             child: Text(

// //                               "Quay lại",

// //                               style: TextStyle(

// //                                 color: Color(0xFF6B7280),

// //                                 fontSize: 16,

// //                               ),

// //                             ),

// //                           ),
// //                           ),

// //                         ],

// //                       )

// //                     ),

// //                   ),

// //                 ),

// //               ),

// //             ],

// //           ),

// //         ),

// //       ),

// //     );

// //   }

// // }
