import 'package:flutter/material.dart';
import 'dart:math';
import 'signup_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _isLogin = true;
  bool _rememberMe = false;
  bool _isEmailFocused = false;
  bool _isPasswordFocused = false;

  late AnimationController _logoController;
  late AnimationController _headingController;
  late AnimationController _subheadingController;
  late AnimationController _cardController;
  late AnimationController _tabController;
  late AnimationController _glowController;
  late AnimationController _buttonArrowController;
  late AnimationController _checkboxController;

  late Animation<double> _logoScale;
  late Animation<double> _logoFloat;
  late Animation<double> _headingOpacity;
  late Animation<Offset> _headingSlide;
  late Animation<double> _subheadingOpacity;
  late Animation<double> _cardSlide;
  late Animation<double> _cardOpacity;
  late Animation<double> _glowAnimation;
  late Animation<double> _tabIndicatorPosition;
  late Animation<double> _buttonArrowSlide;
  late Animation<double> _checkboxScale;

  @override
  void initState() {
    super.initState();

    // Logo animations
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _logoFloat = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeInOut),
    );
    _logoScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.8, end: 1.1), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.1, end: 1.0), weight: 50),
    ]).animate(_logoController);

    // Glow animation for logo
    _glowController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // Heading animations
    _headingController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _headingOpacity = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: 1), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1, end: 1), weight: 60),
    ]).animate(_headingController);
    _headingSlide = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _headingController,
            curve: Curves.easeOutCubic,
          ),
        );

    // Subheading animation
    _subheadingController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _subheadingOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _subheadingController, curve: Curves.easeIn),
    );

    // Card animation
    _cardController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _cardSlide = Tween<double>(begin: 50, end: 0).animate(
      CurvedAnimation(parent: _cardController, curve: Curves.easeOutCubic),
    );
    _cardOpacity = Tween<double>(begin: 0, end: 1).animate(_cardController);

    // Tab animation
    _tabController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _tabIndicatorPosition = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _tabController, curve: Curves.easeInOut));

    // Button arrow animation
    _buttonArrowController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _buttonArrowSlide = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(parent: _buttonArrowController, curve: Curves.easeInOut),
    );

    // Checkbox animation
    _checkboxController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _checkboxScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1, end: 1.2), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1), weight: 50),
    ]).animate(_checkboxController);

    // Start animations
    Future.delayed(const Duration(milliseconds: 300), () {
      _logoController.forward();
      Future.delayed(const Duration(milliseconds: 200), () {
        _headingController.forward();
        Future.delayed(const Duration(milliseconds: 400), () {
          _subheadingController.forward();
          _cardController.forward();
        });
      });
    });

    // Auto play glow
    _glowController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _headingController.dispose();
    _subheadingController.dispose();
    _cardController.dispose();
    _tabController.dispose();
    _glowController.dispose();
    _buttonArrowController.dispose();
    _checkboxController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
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
            colors: [Color(0xFF1E3A5F), Color(0xFF0F2027), Color(0xFF2C5364)],
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Animated background particles
            _buildAnimatedBackground(),
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    // Animated Logo
                    Center(child: _buildAnimatedLogo()),
                    const SizedBox(height: 40),
                    // Hero Heading
                    _buildHeroHeading(),
                    const SizedBox(height: 12),
                    // Personal Subheading
                    _buildPersonalSubheading(),
                    const SizedBox(height: 40),
                    // Auth Toggle
                    _buildAuthToggle(),
                    const SizedBox(height: 30),
                    // Premium Glass Card
                    _buildAuthCard(),
                    const SizedBox(height: 24),
                    // Hero Button
                    _buildHeroButton(),
                    const SizedBox(height: 30),
                    // Elegant Divider
                    _buildElegantDivider(),
                    const SizedBox(height: 24),
                    // Modern Social Login
                    _buildSocialLogin(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _glowController,
        builder: (context, child) {
          return CustomPaint(
            painter: _BackgroundParticlesPainter(
              time: DateTime.now().millisecondsSinceEpoch.toDouble(),
              glowIntensity: _glowAnimation.value,
            ),
          );
        },
      ),
    );
  }

  Widget _buildAnimatedLogo() {
    return AnimatedBuilder(
      animation: Listenable.merge([_logoController, _logoFloat, _logoScale]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, sin(_logoFloat.value * 2 * pi) * 8),
          child: Transform.scale(
            scale: _logoScale.value,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(
                      0xFF667eea,
                    ).withOpacity(0.3 * _glowAnimation.value),
                    const Color(
                      0xFF764ba2,
                    ).withOpacity(0.1 * _glowAnimation.value),
                    Colors.transparent,
                  ],
                  stops: const [0, 0.7, 1],
                ),
              ),
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    Color(0xFF667eea),
                    Color(0xFF764ba2),
                    Color(0xFFFF6B6B),
                  ],
                ).createShader(bounds),
                child: const Icon(Icons.school, size: 80, color: Colors.white),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeroHeading() {
    return AnimatedBuilder(
      animation: Listenable.merge([_headingOpacity, _headingSlide]),
      builder: (context, child) {
        return Opacity(
          opacity: _headingOpacity.value,
          child: Transform.translate(
            offset: _headingSlide.value * 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to',
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.white.withOpacity(0.8),
                    fontWeight: FontWeight.w300,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [
                      const Color(0xFF667eea),
                      const Color(0xFF764ba2),
                      Colors.white,
                    ],
                    stops: const [0, 0.7, 1],
                  ).createShader(bounds),
                  child: AnimatedBuilder(
                    animation: _glowController,
                    builder: (context, child) {
                      return Text(
                        'EduLearn',
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 1.2,
                          shadows: [
                            Shadow(
                              color: const Color(0xFF764ba2).withOpacity(0.5 * _glowAnimation.value),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPersonalSubheading() {
    final subheadings = [
      "Let's continue where you left off",
      "Your learning journey resumes here",
      "Great minds learn together",
      "Unlock your potential today",
    ];
    final currentSubheading =
        subheadings[DateTime.now().second % subheadings.length];

    return AnimatedBuilder(
      animation: _subheadingOpacity,
      builder: (context, child) {
        return Opacity(
          opacity: _subheadingOpacity.value,
          child: Text(
            currentSubheading,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
              fontWeight: FontWeight.w400,
              fontStyle: FontStyle.italic,
            ),
          ),
        );
      },
    );
  }

  Widget _buildAuthToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // Animated indicator
          AnimatedBuilder(
            animation: _tabIndicatorPosition,
            builder: (context, child) {
              return Positioned(
                left:
                    MediaQuery.of(context).size.width *
                    0.5 *
                    _tabIndicatorPosition.value,
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.5 - 8,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF667eea).withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (!_isLogin) {
                      _tabController.reverse();
                      setState(() => _isLogin = true);
                      // Haptic feedback
                      _vibrate();
                    }
                  },
                  child: Container(
                    height: 40,
                    alignment: Alignment.center,
                    child: Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: _isLogin ? Colors.black : Colors.white70,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (_isLogin) {
                      _tabController.forward();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpScreen(),
                        ),
                      ).then((_) {
                        _tabController.reverse();
                      });
                      // Haptic feedback
                      _vibrate();
                    }
                  },
                  child: Container(
                    height: 40,
                    alignment: Alignment.center,
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: !_isLogin ? Colors.black : Colors.white70,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAuthCard() {
    return AnimatedBuilder(
      animation: Listenable.merge([_cardSlide, _cardOpacity]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _cardSlide.value),
          child: Opacity(
            opacity: _cardOpacity.value,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.15),
                    Colors.white.withOpacity(0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  width: 1,
                  color: Colors.white.withOpacity(0.2),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                  BoxShadow(
                    color: const Color(0xFF667eea).withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildEmailField(),
                    const SizedBox(height: 20),
                    _buildPasswordField(),
                    const SizedBox(height: 16),
                    _buildRememberForgot(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmailField() {
    return Focus(
      onFocusChange: (hasFocus) {
        setState(() => _isEmailFocused = hasFocus);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isEmailFocused
                ? const Color(0xFF667eea).withOpacity(0.8)
                : Colors.transparent,
            width: 2,
          ),
          boxShadow: _isEmailFocused
              ? [
                  BoxShadow(
                    color: const Color(0xFF667eea).withOpacity(0.4),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ]
              : [],
        ),
        child: TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: 'Email Address',
            labelStyle: const TextStyle(color: Colors.white70),
            prefixIcon: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              child: Icon(
                Icons.email_outlined,
                color: _isEmailFocused
                    ? const Color(0xFF667eea)
                    : Colors.white70,
              ),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              _shakeField();
              return 'Please enter your email';
            }
            if (!value.contains('@')) {
              _shakeField();
              return 'Please enter a valid email';
            }
            return null;
          },
        ),
      ),
    );
  }

  Widget _buildPasswordField() {
    return Focus(
      onFocusChange: (hasFocus) {
        setState(() => _isPasswordFocused = hasFocus);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isPasswordFocused
                    ? const Color(0xFF667eea).withOpacity(0.8)
                    : Colors.transparent,
                width: 2,
              ),
              boxShadow: _isPasswordFocused
                  ? [
                      BoxShadow(
                        color: const Color(0xFF667eea).withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ]
                  : [],
            ),
            child: TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Password',
                labelStyle: const TextStyle(color: Colors.white70),
                prefixIcon: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    Icons.lock_outline,
                    color: _isPasswordFocused
                        ? const Color(0xFF667eea)
                        : Colors.white70,
                  ),
                ),
                suffixIcon: GestureDetector(
                  onTap: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(scale: animation, child: child);
                    },
                    child: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      key: ValueKey<bool>(_obscurePassword),
                      color: const Color(0xFF667eea),
                    ),
                  ),
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  _shakeField();
                  return 'Please enter your password';
                }
                if (value.length < 6) {
                  _shakeField();
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 8),
          // Password strength bar
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 2,
            width: _passwordController.text.isEmpty
                ? 0
                : _passwordController.text.length * 20.0,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.red,
                  _passwordController.text.length < 6
                      ? Colors.orange
                      : _passwordController.text.length < 10
                      ? Colors.yellow
                      : Colors.green,
                ],
              ),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRememberForgot() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () {
                setState(() => _rememberMe = !_rememberMe);
                if (_rememberMe) {
                  _checkboxController.forward(from: 0);
                }
              },
              child: AnimatedBuilder(
                animation: _checkboxScale,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _checkboxScale.value,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: _rememberMe
                            ? const Color(0xFFFFD700)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: _rememberMe
                              ? const Color(0xFFFFD700)
                              : Colors.white70,
                          width: 2,
                        ),
                      ),
                      child: _rememberMe
                          ? const Icon(
                              Icons.check,
                              size: 16,
                              color: Colors.black,
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            const Text('Remember me', style: TextStyle(color: Colors.white70)),
          ],
        ),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Password reset link sent! 📧'),
                  backgroundColor: Color(0xFF667eea),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: const Text(
                'Forgot Password?',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroButton() {
    return MouseRegion(
      onEnter: (_) => _buttonArrowController.forward(),
      onExit: (_) => _buttonArrowController.reverse(),
      child: GestureDetector(
        onTapDown: (_) => _buttonArrowController.forward(),
        onTapUp: (_) => _buttonArrowController.reverse(),
        onTapCancel: () => _buttonArrowController.reverse(),
        onTap: _handleLogin,
        child: AnimatedBuilder(
          animation: Listenable.merge([_buttonArrowSlide, _glowAnimation]),
          builder: (context, child) {
            return Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: const Color(
                      0xFF667eea,
                    ).withOpacity(0.5 + 0.3 * _glowAnimation.value),
                    blurRadius: 30,
                    spreadRadius: 2,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  if (_isLoading)
                    const Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Start Learning',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(width: 12),
                        AnimatedBuilder(
                          animation: _buttonArrowSlide,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(_buttonArrowSlide.value, 0),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 24,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildElegantDivider() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.white.withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'or continue with',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.white.withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialLogin() {
    return Row(
      children: [
        Expanded(
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                _vibrate();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Google login coming soon! 🔐'),
                    backgroundColor: Color(0xFFEA4335),
                  ),
                );
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.g_mobiledata,
                      color: Colors.white,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Google',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                _vibrate();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Apple login coming soon! 🍎'),
                    backgroundColor: Colors.black,
                  ),
                );
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.apple, color: Colors.white, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      'Apple',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login successful! Welcome to EduLearn 🎓'),
          backgroundColor: Color(0xFF2A9D8F),
          behavior: SnackBarBehavior.floating,
        ),
      );
      // Navigate to home screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  void _vibrate() {
    // For haptic feedback, you can use: HapticFeedback.lightImpact();
    // Requires import: 'package:flutter/services.dart';
  }

  void _shakeField() {
    // Implement shake animation using a separate AnimationController
  }
}

class _BackgroundParticlesPainter extends CustomPainter {
  final double time;
  final double glowIntensity;

  _BackgroundParticlesPainter({
    required this.time,
    required this.glowIntensity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFF667eea).withOpacity(0.05 * glowIntensity),
              const Color(0xFF764ba2).withOpacity(0.03 * glowIntensity),
              Colors.transparent,
            ],
            stops: const [0, 0.7, 1],
          ).createShader(
            Rect.fromCircle(
              center: size.center(Offset.zero),
              radius: size.width * 0.5,
            ),
          );

    canvas.drawCircle(size.center(Offset.zero), size.width * 0.5, paint);

    // Draw floating particles
    for (int i = 0; i < 20; i++) {
      final x = sin(time * 0.001 + i) * size.width * 0.3 + size.width * 0.5;
      final y =
          cos(time * 0.001 + i * 0.5) * size.height * 0.2 + size.height * 0.5;
      final radius = sin(time * 0.002 + i) * 2 + 2;

      final particlePaint = Paint()
        ..color = const Color(
          0xFFFFD700,
        ).withOpacity(0.1 * sin(time * 0.001 + i).abs());

      canvas.drawCircle(Offset(x, y), radius, particlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
