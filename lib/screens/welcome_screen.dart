// import 'package:flutter/material.dart';
// import 'package:animated_text_kit/animated_text_kit.dart';
// import '../widgets/background_icons.dart';
// import 'login_screen.dart';
// import 'signup_screen.dart';

// class WelcomeScreen extends StatefulWidget {
//   const WelcomeScreen({super.key});

//   @override
//   State<WelcomeScreen> createState() => _WelcomeScreenState();
// }

// class _WelcomeScreenState extends State<WelcomeScreen>
//     with TickerProviderStateMixin {
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late AnimationController _scaleController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _scaleAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _initAnimations();
//   }

//   void _initAnimations() {
//     _fadeController = AnimationController(
//       duration: const Duration(milliseconds: 2000),
//       vsync: this,
//     );

//     _slideController = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     );

//     _scaleController = AnimationController(
//       duration: const Duration(milliseconds: 1800),
//       vsync: this,
//     );

//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
//     );

//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _slideController,
//       curve: Curves.easeOutCubic,
//     ));

//     _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
//     );

//     _fadeController.forward();
//     _slideController.forward();
//     Future.delayed(const Duration(milliseconds: 500), () {
//       _scaleController.forward();
//     });
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     _slideController.dispose();
//     _scaleController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: RadialGradient(
//             center: Alignment.center,
//             radius: 1.2,
//             colors: [
//               Color(0xFF1E3A5F),
//               Color(0xFF0F2027),
//               Color(0xFF2C5364),
//             ],
//             stops: [0.0, 0.6, 1.0],
//           ),
//         ),
//         child: Stack(
//           children: [
//             const BackgroundIcons(),
//             SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 60),
//                       _buildLogo(),
//                       const SizedBox(height: 30),
//                       _buildTitle(),
//                       const SizedBox(height: 16),
//                       _buildSubtitle(),
//                       const SizedBox(height: 20),
//                       _buildStats(),
//                       const SizedBox(height: 30),
//                       _buildFeatureCards(),
//                       const SizedBox(height: 30),
//                       _buildButtons(),
//                       const SizedBox(height: 40),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLogo() {
//     return ScaleTransition(
//       scale: _scaleAnimation,
//       child: Container(
//         width: 100,
//         height: 100,
//         decoration: BoxDecoration(
//           color: const Color(0xFFF4B41A),
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0xFFF4B41A).withOpacity(0.4),
//               blurRadius: 20,
//               offset: const Offset(0, 10),
//             ),
//           ],
//         ),
//         child: const Icon(
//           Icons.school,
//           color: Colors.black,
//           size: 50,
//         ),
//       ),
//     );
//   }

//   Widget _buildTitle() {
//     return SlideTransition(
//       position: _slideAnimation,
//       child: Column(
//         children: [
//           const Text(
//             'EduLearn',
//             style: TextStyle(
//               fontSize: 48,
//               fontWeight: FontWeight.w600,
//               color: const Color(0xFFF4B41A),
//               letterSpacing: 1.2,
//               fontFamily: 'serif',
//               shadows: [
//                 Shadow(
//                   color: Colors.black45,
//                   offset: Offset(0, 2),
//                   blurRadius: 4,
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'Your Gateway to Knowledge',
//             style: TextStyle(
//               fontSize: 16,
//               color: Color(0xFFE5E7EB).withOpacity(0.8),
//               fontWeight: FontWeight.w400,
//               letterSpacing: 0.3,
//               height: 1.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSubtitle() {
//     return FadeTransition(
//       opacity: _fadeAnimation,
//       child: Column(
//         children: [
//           AnimatedTextKit(
//             animatedTexts: [
//               TypewriterAnimatedText(
//                 'Join thousands of students learning from world-class educators.',
//                 textAlign: TextAlign.center,
//                 textStyle: TextStyle(
//                   fontSize: 18,
//                   color: Color(0xFFE5E7EB).withOpacity(0.7),
//                   fontWeight: FontWeight.w400,
//                   height: 1.5,
//                 ),
//                 speed: const Duration(milliseconds: 50),
//               ),
//             ],
//             totalRepeatCount: 1,
//           ),
//           const SizedBox(height: 12),
//           const Text(
//             'Start your journey today.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 20,
//               color: Colors.white,
//               fontWeight: FontWeight.w600,
//               letterSpacing: 0.5,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStats() {
//     return FadeTransition(
//       opacity: _fadeAnimation,
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildStatItem('50K+', 'Students'),
//           _buildStatItem('500+', 'Courses'),
//           _buildStatItem('100+', 'Instructors'),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatItem(String number, String label) {
//     return Column(
//       children: [
//         Text(
//           number,
//           style: const TextStyle(
//             fontSize: 28,
//             fontWeight: FontWeight.w900,
//             color: Color(0xFFF4B41A),
//             letterSpacing: -0.5,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 13,
//             color: Color(0xFFE5E7EB),
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildFeatureCards() {
//     return FadeTransition(
//       opacity: _fadeAnimation,
//       child: Row(
//         children: [
//           Expanded(
//             child: _buildFeatureCard(
//               Icons.library_books,
//               '1000+ Courses',
//               'Learn anything',
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildFeatureCard(
//               Icons.verified,
//               'Certificates',
//               'Earn credentials',
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildFeatureCard(
//               Icons.people,
//               'Community',
//               'Learn together',
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFeatureCard(IconData icon, String title, String subtitle) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFF1F2937)),
//       ),
//       child: Column(
//         children: [
//           Icon(
//             icon,
//             color: const Color(0xFFF4B41A),
//             size: 32,
//           ),
//           const SizedBox(height: 12),
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFFE5E7EB),
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             subtitle,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontSize: 12,
//               color: Color(0xFFE5E7EB),
//               fontWeight: FontWeight.w400,
//               height: 1.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildButtons() {
//     return SlideTransition(
//       position: _slideAnimation,
//       child: Column(
//         children: [
//           _buildPrimaryButton(
//             'Get Started →',
//             () => _navigateToScreen(const LoginScreen()),
//           ),
//           const SizedBox(height: 16),
//           _buildSecondaryButton(
//             'Explore Courses',
//             () => _navigateToScreen(const SignUpScreen()),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPrimaryButton(String text, VoidCallback onPressed) {
//     return Container(
//       width: double.infinity,
//       height: 56,
//       decoration: BoxDecoration(
//         color: const Color(0xFFF4B41A),
//         borderRadius: BorderRadius.circular(28),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFFF4B41A).withOpacity(0.4),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           shadowColor: Colors.transparent,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(28),
//           ),
//         ),
//         child: Text(
//           text,
//           style: const TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.w600,
//             color: Colors.black,
//             letterSpacing: 0.5,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSecondaryButton(String text, VoidCallback onPressed) {
//     return Container(
//       width: double.infinity,
//       height: 56,
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(28),
//         border: Border.all(color: const Color(0xFF1F2937), width: 1),
//       ),
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           shadowColor: Colors.transparent,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(28),
//           ),
//         ),
//         child: Text(
//           text,
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w500,
//             color: Color(0xFFE5E7EB),
//             letterSpacing: 0.3,
//           ),
//         ),
//       ),
//     );
//   }

//   void _navigateToScreen(Widget screen) {
//     Navigator.push(
//       context,
//       PageRouteBuilder(
//         pageBuilder: (context, animation, secondaryAnimation) => screen,
//         transitionsBuilder: (context, animation, secondaryAnimation, child) {
//           return SlideTransition(
//             position: Tween<Offset>(
//               begin: const Offset(1.0, 0.0),
//               end: Offset.zero,
//             ).animate(CurvedAnimation(
//               parent: animation,
//               curve: Curves.easeInOutCubic,
//             )),
//             child: FadeTransition(opacity: animation, child: child),
//           );
//         },
//         transitionDuration: const Duration(milliseconds: 600),
//       ),
//     );
//   }
// }