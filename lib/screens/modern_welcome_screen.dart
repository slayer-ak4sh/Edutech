import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../widgets/background_icons.dart';
import 'login_screen.dart';

class ModernWelcomeScreen extends StatefulWidget {
  const ModernWelcomeScreen({super.key});

  @override
  State<ModernWelcomeScreen> createState() => _ModernWelcomeScreenState();
}

class _ModernWelcomeScreenState extends State<ModernWelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _initAnimations();
  }

  void _initAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.2,
            colors: [
              Color(0xFF1E3A5F),
              Color(0xFF0F2027),
              Color(0xFF2C5364),
            ],
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: Stack(
          children: [
            const BackgroundIcons(),
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  _buildHeader(),
                  const SizedBox(height: 40),
                  Expanded(
                    child: _buildFeatureCards(),
                  ),
                  _buildPageIndicator(),
                  const SizedBox(height: 30),
                  _buildGetStartedButton(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF667eea).withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(Icons.school_rounded, color: Colors.white, size: 40),
          ),
          const SizedBox(height: 24),
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFFFFD700), Color(0xFFFFA500), Color(0xFFFF6B6B)],
            ).createShader(bounds),
            child: const Text(
              'EduLearn',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 1.2,
                fontFamily: 'serif',
              ),
            ),
          ),
          const SizedBox(height: 8),
          AnimatedTextKit(
            animatedTexts: [
              TypewriterAnimatedText(
                'Transform your learning experience',
                textStyle: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.5,
                ),
                speed: const Duration(milliseconds: 100),
              ),
            ],
            totalRepeatCount: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCards() {
    return PageView.builder(
      controller: _pageController,
      onPageChanged: (index) {
        setState(() {
          _currentPage = index;
        });
      },
      itemCount: 3,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: _pageController,
          builder: (context, child) {
            double value = 0;
            if (_pageController.position.haveDimensions) {
              value = _pageController.page! - index;
              value = (value * 0.15).clamp(-1, 1);
            }
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002)
                ..rotateZ(value * 0.1)
                ..rotateY(value * 0.3),
              child: child,
            );
          },
          child: _getFeatureCard(index),
        );
      },
    );
  }

  Widget _getFeatureCard(int index) {
    switch (index) {
      case 0:
        return _buildFeatureCard(
          gradient: const LinearGradient(
            colors: [Color(0xFF0F4C75), Color(0xFF3282B8)],
          ),
          icon: Icons.headset_mic_rounded,
          title: 'Listen & Capture',
          subtitle: 'Smart Recording',
          description: 'Record lectures and meetings\nwith live AI suggestions',
          mockupWidget: _buildMockupUI1(),
        );
      case 1:
        return _buildFeatureCard(
          gradient: const LinearGradient(
            colors: [Color(0xFF6A4C93), Color(0xFFA8DADC)],
          ),
          icon: Icons.auto_awesome_rounded,
          title: 'Smart Notes',
          subtitle: 'AI Understanding',
          description: 'Transform conversations\ninto organized notes',
          mockupWidget: _buildMockupUI2(),
        );
      case 2:
        return _buildFeatureCard(
          gradient: const LinearGradient(
            colors: [Color(0xFF2A9D8F), Color(0xFF8FE1A2)],
          ),
          icon: Icons.task_alt_rounded,
          title: 'Plan & Execute',
          subtitle: 'Productivity Flow',
          description: 'Organize tasks and\nexecute your plans',
          mockupWidget: _buildMockupUI3(),
        );
      default:
        return Container();
    }
  }

  Widget _buildFeatureCard({
    required Gradient gradient,
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
    required Widget mockupWidget,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 40),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white70,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Flexible(
              child: mockupWidget,
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.9),
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMockupUI1() {
    return ClipRect(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(6),
        child: Stack(
          children: [
            Positioned(
              top: 6,
              left: 0,
              child: Row(
                children: [
                  Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Recording...',
                    style: TextStyle(color: Color(0xFF2D3748), fontSize: 8),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 6,
              left: 0,
              right: 0,
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(1),
                ),
                child: FractionallySizedBox(
                  widthFactor: 0.7,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF3282B8),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMockupUI2() {
    return ClipRect(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(6),
        child: Stack(
          children: [
            const Positioned(
              top: 2,
              left: 0,
              child: Text(
                '📝 Notes',
                style: TextStyle(color: Color(0xFF2D3748), fontSize: 8, fontWeight: FontWeight.bold),
              ),
            ),
            Positioned(
              top: 14,
              left: 0,
              child: Row(
                children: [
                  Container(
                    width: 3,
                    height: 3,
                    decoration: const BoxDecoration(
                      color: Color(0xFF718096),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 3),
                  const Text('Key concepts', style: TextStyle(color: Color(0xFF718096), fontSize: 7)),
                ],
              ),
            ),
            Positioned(
              top: 24,
              left: 0,
              child: Row(
                children: [
                  Container(
                    width: 3,
                    height: 3,
                    decoration: const BoxDecoration(
                      color: Color(0xFF718096),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 3),
                  const Text('Action items', style: TextStyle(color: Color(0xFF718096), fontSize: 7)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMockupUI3() {
    return ClipRect(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(6),
        child: Stack(
          children: [
            const Positioned(
              top: 2,
              left: 0,
              child: Text(
                '✅ Tasks',
                style: TextStyle(color: Color(0xFF2D3748), fontSize: 8, fontWeight: FontWeight.bold),
              ),
            ),
            Positioned(
              top: 14,
              left: 0,
              child: Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFF2A9D8F),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check, color: Colors.white, size: 4),
                  ),
                  const SizedBox(width: 3),
                  const Text('Review chapter', style: TextStyle(color: Color(0xFF718096), fontSize: 7, decoration: TextDecoration.lineThrough)),
                ],
              ),
            ),
            Positioned(
              top: 24,
              left: 0,
              child: Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE2E8F0),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 3),
                  const Text('Assignment', style: TextStyle(color: Color(0xFF718096), fontSize: 7)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteItem(String text, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.5),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 3,
            decoration: BoxDecoration(
              color: textColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(color: textColor, fontSize: 9),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskItem(String text, bool isCompleted) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.5),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: isCompleted ? const Color(0xFF2A9D8F) : const Color(0xFFE2E8F0),
              shape: BoxShape.circle,
            ),
            child: isCompleted
                ? const Icon(Icons.check, color: Colors.white, size: 6)
                : null,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: const Color(0xFF718096),
              fontSize: 9,
              decoration: isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentPage == 0 ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == 0
                ? const Color(0xFF3282B8)
                : const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentPage == 1 ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == 1
                ? const Color(0xFF6A4C93)
                : const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentPage == 2 ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == 2
                ? const Color(0xFF2A9D8F)
                : const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }

  Widget _buildGetStartedButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF667eea).withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          ),
          child: const Text(
            'Get Started',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature feature coming soon! 🚀'),
        backgroundColor: const Color(0xFF667eea),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}