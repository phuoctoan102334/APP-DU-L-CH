import 'package:flutter/material.dart';
import 'onboarding_screen.dart';

class AppBootScreen extends StatefulWidget {
  const AppBootScreen({super.key});

  @override
  State<AppBootScreen> createState() => _AppBootScreenState();
}

class _AppBootScreenState extends State<AppBootScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeFlowView()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00BFA5),
      body: Stack(
        children: [
          // Blob góc trên trái
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: const Color(0xFF00897B).withOpacity(0.35),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Mây trái
          Positioned(top: 100, left: 30, child: _cloud(70)),
          // Mây phải + máy bay
          Positioned(
            top: 110,
            right: 25,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _cloud(90),
                const SizedBox(height: 5),
                Transform.rotate(
                  angle: -0.3,
                  child:
                      const Icon(Icons.flight, color: Colors.white, size: 30),
                ),
              ],
            ),
          ),
          // Đường bay đứt nét
          Positioned(
            top: 148,
            left: 65,
            child: CustomPaint(
              size: const Size(220, 55),
              painter: _DottedLinePainter(),
            ),
          ),
          // Cây phía dưới trái
          Positioned(
            bottom: 0,
            left: 0,
            child: CustomPaint(
                size: const Size(110, 200), painter: _ForegroundTreeLeft()),
          ),
          // Trang trí phía dưới phải
          Positioned(
            bottom: 0,
            right: 0,
            child: CustomPaint(
                size: const Size(80, 130), painter: _ForegroundTreeRight()),
          ),
          // Nón lá vàng
          Positioned(
            bottom: 55,
            left: MediaQuery.of(context).size.width * 0.42,
            child: Container(
              width: 55,
              height: 24,
              decoration: BoxDecoration(
                color: const Color(0xFFFFC107),
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          // Logo Fellow4U
          FadeTransition(
            opacity: _fadeAnim,
            child: Center(
              child: Image.asset('img/Logo12.png',
                  width: 200, fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cloud(double size) {
    return Stack(children: [
      Container(
        width: size,
        height: size * 0.55,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.22),
          borderRadius: BorderRadius.circular(size),
        ),
      ),
      Positioned(
        top: -size * 0.18,
        left: size * 0.18,
        child: Container(
          width: size * 0.45,
          height: size * 0.45,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.18),
            shape: BoxShape.circle,
          ),
        ),
      ),
    ]);
  }
}

class _DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    const dw = 8.0, ds = 5.0;
    final path = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(size.width * 0.5, 0, size.width, size.height * 0.5);
    for (final m in path.computeMetrics()) {
      double d = 0;
      while (d < m.length) {
        final s = m.getTangentForOffset(d);
        final e = m.getTangentForOffset(d + dw);
        if (s != null && e != null)
          canvas.drawLine(s.position, e.position, paint);
        d += dw + ds;
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _ForegroundTreeLeft extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()..color = const Color(0xFF00897B);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTWH(5, size.height * 0.25, 55, size.height * 0.75),
          const Radius.circular(35)),
      p1,
    );
    final p2 = Paint()..color = const Color(0xFF00897B).withOpacity(0.55);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTWH(62, size.height * 0.45, 32, size.height * 0.55),
          const Radius.circular(20)),
      p2,
    );
  }

  @override
  bool shouldRepaint(_) => false;
}

class _ForegroundTreeRight extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = const Color(0xFF00897B).withOpacity(0.5);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTWH(20, size.height * 0.38, 38, size.height * 0.62),
          const Radius.circular(22)),
      p,
    );
  }

  @override
  bool shouldRepaint(_) => false;
}
