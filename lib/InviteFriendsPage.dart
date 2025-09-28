// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter/services.dart'; // For Clipboard
// import 'package:share_plus/share_plus.dart'; // For sharing

// class InviteFriendsPage extends StatelessWidget {
//   const InviteFriendsPage({Key? key}) : super(key: key);

//   final String referralCode = "NEXTGRAD123";

//   void _copyReferralCode(BuildContext context) {
//     Clipboard.setData(ClipboardData(text: referralCode));
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Referral code copied!'),
//         backgroundColor: Colors.green,
//       ),
//     );
//   }

//   void _shareReferral(BuildContext context) {
//     Share.share(
//         'Join NextGrad using my referral code $referralCode and unlock rewards!');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFF1A1A40),
//       appBar: AppBar(
//         backgroundColor: Color(0xFF1A1A40),
//         elevation: 0,
//         title: Text(
//           'Invite Friends',
//           style: GoogleFonts.poppins(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             color: Color(0xFFD6F0FF),
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // Referral Code Card
//             Card(
//               color: Color(0xFF27275A),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//                 child: Column(
//                   children: [
//                     Text(
//                       'Your Referral Code',
//                       style: GoogleFonts.poppins(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w500,
//                         color: Color(0xFFD6F0FF),
//                       ),
//                     ),
//                     SizedBox(height: 12),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         SelectableText(
//                           referralCode,
//                           style: GoogleFonts.poppins(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFF87CEEB),
//                             letterSpacing: 2,
//                           ),
//                         ),
//                         SizedBox(width: 12),
//                         IconButton(
//                           icon: Icon(Icons.copy, color: Color(0xFF87CEEB)),
//                           onPressed: () => _copyReferralCode(context),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             // Benefits Card
//             Card(
//               color: Color(0xFF27275A),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Why Invite Friends?',
//                       style: GoogleFonts.poppins(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w500,
//                         color: Color(0xFFD6F0FF),
//                       ),
//                     ),
//                     SizedBox(height: 12),
//                     Row(
//                       children: [
//                         Icon(Icons.star, color: Color(0xFF87CEEB)),
//                         SizedBox(width: 8),
//                         Expanded(
//                           child: Text(
//                             'Unlock extra features in the app',
//                             style: GoogleFonts.poppins(
//                               fontSize: 14,
//                               color: Colors.grey[300],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 8),
//                     Row(
//                       children: [
//                         Icon(Icons.card_giftcard, color: Color(0xFF87CEEB)),
//                         SizedBox(width: 8),
//                         Expanded(
//                           child: Text(
//                             'Earn rewards for each friend who joins',
//                             style: GoogleFonts.poppins(
//                               fontSize: 14,
//                               color: Colors.grey[300],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             // Share Options
//             Expanded(
//               child: GridView.count(
//                 crossAxisCount: 3,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 children: [
//                   _buildShareButton(Icons.message, 'WhatsApp', context),
//                   _buildShareButton(Icons.email, 'Email', context),
//                   _buildShareButton(Icons.sms, 'SMS', context),
//                   _buildShareButton(Icons.copy, 'Copy Link', context),
//                   _buildShareButton(Icons.share, 'More', context),
//                 ],
//               ),
//             ),
//             // Invite Button
//             ElevatedButton(
//               onPressed: () => _shareReferral(context),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Color(0xFF87CEEB),
//                 padding: EdgeInsets.symmetric(vertical: 16),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//               ),
//               child: Text(
//                 'Invite Friends',
//                 style: GoogleFonts.poppins(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF1A1A40),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildShareButton(IconData icon, String label, BuildContext context) {
//     return GestureDetector(
//       onTap: () => _shareReferral(context),
//       child: Card(
//         color: Color(0xFF27275A),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: Color(0xFF87CEEB), size: 32),
//             SizedBox(height: 8),
//             Text(
//               label,
//               style: GoogleFonts.poppins(
//                 color: Color(0xFFD6F0FF),
//                 fontSize: 14,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
