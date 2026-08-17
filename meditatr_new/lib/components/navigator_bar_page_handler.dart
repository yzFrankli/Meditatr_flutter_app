// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:meditatr_new/pages/explore_page.dart';
// import 'package:meditatr_new/pages/home_page.dart';
// import 'package:meditatr_new/pages/meditate_page.dart';
// import 'package:meditatr_new/pages/profile_page.dart';

// class HomeNav extends StatefulWidget {
//   final int currentPageIndex;
//   const HomeNav({super.key, required this.currentPageIndex});

//   @override
//   State<HomeNav> createState() => _HomeNavState();
// }

// class _HomeNavState extends State<HomeNav> {
//   int pageIndex = 0;

//   final List<dynamic> pages = [
//     const HomePage(currentPageIndex: 0,),
//     const MeditatePage(),
//     const ExplorePage(),
//     const ProfilePage(),
//   ];

//   final pageName = [
//     '/homepage',
//     '/meditatepage',
//     '/explorepage',
//     '/profilepage',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//         height: 80,
//         decoration: BoxDecoration(color:  Color.fromARGB(500, 154, 144, 136)),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _navIcon(Icons.home_rounded, 0, "Home"),
//                 _navIcon(Icons.add, 1, "Record"),
//                 _navIcon(Icons.search, 2, "Explore"),
//                 _navIcon(Icons.person, 3, "You"),
//               ],
//             ),
//             const SizedBox(height: 8),
//           ],
//         ),
//       );
    
//   }

//   Widget _navIcon(IconData icon, int index, String pageTitle) {
//     final isSelected = pageIndex == index;

//     return GestureDetector(
//       onTap: () {
//         // Navigator.of(context).pushNamed(pageName[index]);
//         setState(() {
//           pageIndex = index;
//         });
//         HapticFeedback.selectionClick();
//       },
//       child: Column(
//         children: [
//           Icon(
//             icon,
//             color: Colors.white.withValues(alpha: isSelected ? 1.0 : 0.3),
//             size: 34,
//           ),
//           Text(
//             pageTitle,
//             style: TextStyle(fontSize: 10, fontWeight: FontWeight.w400, color: Colors.white.withValues(alpha: isSelected ? 1.0 : 0.5)),
//           ),
//         ],
//       ),
//     );
//   }
// }
