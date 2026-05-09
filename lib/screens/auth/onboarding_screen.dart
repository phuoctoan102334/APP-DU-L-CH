import 'package:flutter/material.dart';
import 'sign_up_step1.dart';

class WelcomeFlowView extends StatefulWidget {
  const WelcomeFlowView({super.key});

  @override
  State<WelcomeFlowView> createState() => _WelcomeFlowViewState();
}

class _WelcomeFlowViewState extends State<WelcomeFlowView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'Find a local guide easily',
      'desc': 'With Fellow4U, you can find a local guide for you trip easily and explore as the way you want.',
      'type': 'walking',
    },
    {
      'title': 'Many tours around the world',
      'desc': 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
      'type': 'tours',
    },
    {
      'title': 'Create a trip and get offers',
      'desc': 'Fellow4U helps you save time and get offers from hundred local guides that suit your trip.',
      'type': 'offers',
    },
  ];

  void _goToSignUp() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RegistrationPhase1()),
    );
  }

  void _goNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _pages.length - 1;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (_, i) => _buildPage(_pages[i]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 36),
              child: isLast
                  ? SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00BFA5),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        onPressed: _goToSignUp,
                        child: const Text('GET STARTED',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2)),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: _goToSignUp,
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                            child: Text('SKIP',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1)),
                          ),
                        ),
                        Row(
                          children: List.generate(_pages.length, (i) => _dot(i)),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00BFA5),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
                          ),
                          onPressed: _goNext,
                          child: const Text('NEXT',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1)),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(Map<String, dynamic> page) {
    return Column(
      children: [
        Expanded(
          flex: 6,
          child: _buildIllustration(page['type'] as String),
        ),
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_currentPage == _pages.length - 1) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (i) => _dot(i)),
                  ),
                  const SizedBox(height: 20),
                ],
                Text(
                  page['title'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const SizedBox(height: 16),
                Text(
                  page['desc'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.grey, height: 1.6),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIllustration(String type) {
    return SizedBox.expand(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _BackgroundShapePainter()),
          ),
          Positioned(top: 20, left: 20, child: _miniCloud(50)),
          Positioned(top: 30, right: 30, child: _miniCloud(35)),
          _buildCharacter(type),
        ],
      ),
    );
  }

  Widget _buildCharacter(String type) {
    switch (type) {
      case 'walking':
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _person(
              hatColor: const Color(0xFFFFC107),
              bodyColor: Colors.white,
              skirtColor: const Color(0xFFFFC107),
              shoeColor: const Color(0xFFFFC107),
              hasBackpack: false,
            ),
            const SizedBox(width: 24),
            _person(
              hatColor: Colors.transparent,
              bodyColor: const Color(0xFFFFC107),
              skirtColor: const Color(0xFF26C6B0),
              shoeColor: Colors.brown,
              hasBackpack: true,
            ),
          ],
        );
      case 'tours':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Cuốn sách/bản đồ lớn
            Container(
              width: 160, height: 110,
              margin: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.landscape, color: Colors.white, size: 40),
                      ),
                    ),
                  ),
                  const SizedBox(width: 2),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107).withOpacity(0.8),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.location_city, color: Colors.white, size: 40),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _person(
              hatColor: Colors.transparent,
              bodyColor: Colors.white,
              skirtColor: const Color(0xFFFFC107),
              shoeColor: const Color(0xFFFFC107),
              hasBackpack: false,
            ),
          ],
        );
      case 'offers':
      default:
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Chat bubble trái
            Column(mainAxisSize: MainAxisSize.min, children: [
              _messageBubbleDisplay(),
              const SizedBox(height: 50),
            ]),
            const SizedBox(width: 10),
            // Map + person
            Column(mainAxisSize: MainAxisSize.min, children: [
              _mapCard(),
              const SizedBox(height: 8),
              _person(
                hatColor: const Color(0xFFFFC107),
                bodyColor: Colors.white,
                skirtColor: const Color(0xFFFFC107),
                shoeColor: const Color(0xFFFFC107),
                hasBackpack: false,
              ),
            ]),
            const SizedBox(width: 10),
            // Chat bubble phải
            Column(mainAxisSize: MainAxisSize.min, children: [
              const SizedBox(height: 50),
              _messageBubbleDisplay(),
            ]),
          ],
        );
    }
  }

  Widget _person({
    required Color hatColor,
    required Color bodyColor,
    required Color skirtColor,
    required Color shoeColor,
    required bool hasBackpack,
  }) {
    return SizedBox(
      width: 75, height: 160,
      child: Stack(alignment: Alignment.center, children: [
        // Thân áo
        Positioned(
          top: 36,
          child: Container(
            width: 32, height: 52,
            decoration: BoxDecoration(
              color: bodyColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
            ),
          ),
        ),
        // Balo
        if (hasBackpack)
          Positioned(
            top: 40, right: 8,
            child: Container(
              width: 20, height: 30,
              decoration: BoxDecoration(
                color: const Color(0xFF80CBC4),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        // Váy/quần
        Positioned(
          top: 80,
          child: Container(
            width: 38, height: 48,
            decoration: BoxDecoration(
              color: skirtColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(14),
                bottomRight: Radius.circular(14),
              ),
            ),
          ),
        ),
        // Đầu
        Positioned(
          top: 4,
          child: Container(
            width: 30, height: 30,
            decoration: const BoxDecoration(
              color: Color(0xFFD4956A),
              shape: BoxShape.circle,
            ),
          ),
        ),
        // Tóc
        Positioned(
          top: 2,
          child: Container(
            width: 30, height: 14,
            decoration: BoxDecoration(
              color: Colors.brown.shade700,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
          ),
        ),
        // Mũ
        if (hatColor != Colors.transparent)
          Positioned(
            top: -4,
            child: Container(
              width: 46, height: 14,
              decoration: BoxDecoration(
                color: hatColor,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        // Giày
        Positioned(
          bottom: 0,
          child: Row(children: [
            Container(
              width: 15, height: 10,
              decoration: BoxDecoration(
                color: shoeColor,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: 15, height: 10,
              decoration: BoxDecoration(
                color: shoeColor,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _mapCard() {
    return Container(
      width: 85, height: 110,
      decoration: BoxDecoration(
        color: const Color(0xFFFFC107),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.location_on, color: Colors.white, size: 22),
        const SizedBox(height: 8),
        Container(height: 6, width: 55, color: Colors.white.withOpacity(0.6), margin: const EdgeInsets.symmetric(horizontal: 12)),
        const SizedBox(height: 4),
        Container(height: 6, width: 45, color: Colors.white.withOpacity(0.4), margin: const EdgeInsets.symmetric(horizontal: 12)),
        const SizedBox(height: 4),
        Container(height: 6, width: 50, color: Colors.white.withOpacity(0.4), margin: const EdgeInsets.symmetric(horizontal: 12)),
      ]),
    );
  }

  Widget _messageBubbleDisplay() {
    return Container(
      width: 65, height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFFFC107),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(height: 5, width: 42, color: Colors.white.withOpacity(0.7)),
        const SizedBox(height: 5),
        Container(height: 5, width: 30, color: Colors.white.withOpacity(0.5)),
      ]),
    );
  }

  Widget _miniCloud(double size) {
    return Container(
      width: size, height: size * 0.55,
      decoration: BoxDecoration(
        color: const Color(0xFF00BFA5).withOpacity(0.3),
        borderRadius: BorderRadius.circular(size),
      ),
    );
  }

  Widget _dot(int index) {
    bool isActive = index == _currentPage;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 22 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF00BFA5) : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _BackgroundShapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()..color = const Color(0xFF00BFA5).withOpacity(0.18);
    final path1 = Path()
      ..moveTo(size.width * 0.1, size.height * 0.8)
      ..cubicTo(-size.width * 0.1, size.height * 0.5, size.width * 0.1, size.height * 0.1, size.width * 0.5, size.height * 0.05)
      ..cubicTo(size.width * 0.9, 0, size.width * 1.1, size.height * 0.4, size.width * 0.9, size.height * 0.75)
      ..cubicTo(size.width * 0.8, size.height * 0.95, size.width * 0.3, size.height, size.width * 0.1, size.height * 0.8)
      ..close();
    canvas.drawPath(path1, p1);

    final p2 = Paint()..color = const Color(0xFF00BFA5).withOpacity(0.28);
    final path2 = Path()
      ..moveTo(size.width * 0.2, size.height * 0.75)
      ..cubicTo(0, size.height * 0.5, size.width * 0.15, size.height * 0.15, size.width * 0.5, size.height * 0.1)
      ..cubicTo(size.width * 0.85, size.height * 0.05, size.width, size.height * 0.45, size.width * 0.82, size.height * 0.72)
      ..cubicTo(size.width * 0.7, size.height * 0.92, size.width * 0.35, size.height * 0.95, size.width * 0.2, size.height * 0.75)
      ..close();
    canvas.drawPath(path2, p2);
  }

  @override
  bool shouldRepaint(_) => false;
}
