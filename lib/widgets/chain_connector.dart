import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';

class ChainConnector extends StatefulWidget {
  final ScrollController? scrollController;

  const ChainConnector({super.key, this.scrollController});

  @override
  State<ChainConnector> createState() => _ChainConnectorState();
}

class _ChainConnectorState extends State<ChainConnector>
    with TickerProviderStateMixin {
  late AnimationController _waveController;
  late Animation<double> _waveAnimation;
  bool _isScrolling = false;
  double _lastScrollOffset = 0.0;
  Timer? _scrollTimer;

  @override
  void initState() {
    super.initState();

    // Wave animation for sine wave effect when scrolling
    _waveController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _waveAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(parent: _waveController, curve: Curves.linear));

    // Listen to scroll events if scrollController is provided
    if (widget.scrollController != null) {
      widget.scrollController!.addListener(_onScroll);
      _lastScrollOffset = widget.scrollController!.offset;
    }
  }

  void _onScroll() {
    if (widget.scrollController != null) {
      final currentOffset = widget.scrollController!.offset;
      final scrollDelta = (currentOffset - _lastScrollOffset).abs();

      // Only trigger animation if there's meaningful scroll movement
      if (scrollDelta > 0.1) {
        if (!_isScrolling) {
          setState(() {
            _isScrolling = true;
          });
          _startWaveAnimation();
        }

        // Cancel previous timer
        _scrollTimer?.cancel();

        // Set new timer with longer delay for smoother experience
        _scrollTimer = Timer(const Duration(milliseconds: 300), () {
          if (mounted) {
            setState(() {
              _isScrolling = false;
            });
            _stopWaveAnimation();
          }
        });
      }

      _lastScrollOffset = currentOffset;
    }
  }

  void _startWaveAnimation() {
    if (!_waveController.isAnimating) {
      _waveController.repeat();
    }
  }

  void _stopWaveAnimation() {
    _waveController
        .animateTo(0.0, duration: const Duration(milliseconds: 300))
        .then((_) {
          if (mounted && !_isScrolling) {
            _waveController.stop();
            _waveController.reset();
          }
        });
  }

  @override
  void dispose() {
    _scrollTimer?.cancel();
    _waveController.dispose();
    widget.scrollController?.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.2,
      height: 320,
      child: Center(
        child: AnimatedBuilder(
          animation: _waveAnimation,
          builder: (context, child) {
            return CustomPaint(
              size: const Size(120, 16),
              painter: ChainWavePainter(
                waveOffset: _isScrolling ? _waveAnimation.value : 0,
                isScrolling: _isScrolling,
              ),
            );
          },
        ),
      ),
    );
  }
}

class ChainWavePainter extends CustomPainter {
  final double waveOffset;
  final bool isScrolling;

  ChainWavePainter({required this.waveOffset, required this.isScrolling});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    // Create gradient for the chain
    final gradient = LinearGradient(
      colors: [
        const Color(0xFF4A90E2),
        const Color(0xFF7B68EE),
        const Color(0xFF9C27B0),
      ],
    );

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    paint.shader = gradient.createShader(rect);

    // Draw chain links only (no horizontal line)
    _drawChainLinks(canvas, size);
  }

  void _drawChainLinks(Canvas canvas, Size size) {
    final linkPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = const Color(0xFF7B68EE);

    final connectionPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = const Color(0xFF9C27B0);

    final centerY = size.height / 2;

    // Draw 6 chain links with proper spacing to cover more distance
    for (int i = 0; i < 6; i++) {
      final x = (i + 1) * size.width / 7;
      double y = centerY;

      if (isScrolling) {
        y = centerY + math.sin((x / size.width * 6 * math.pi) + waveOffset) * 6;
      }

      // All chain links are horizontal
      final linkRect = Rect.fromCenter(
        center: Offset(x, y),
        width: 14.0,
        height: 7.0,
      );

      // Draw the chain link
      canvas.drawOval(linkRect, linkPaint);

      // Draw connection lines between links
      if (i < 5) {
        final nextX = ((i + 2) * size.width / 7);
        double nextY = centerY;

        if (isScrolling) {
          nextY =
              centerY +
              math.sin((nextX / size.width * 6 * math.pi) + waveOffset) * 6;
        }

        // Draw connection line between current and next link
        final connectionPath = Path();
        connectionPath.moveTo(x + 7, y); // Right edge of horizontal link

        // Create a curved connection for better visual
        final controlX = (x + nextX) / 2;
        final controlY = (y + nextY) / 2;
        connectionPath.quadraticBezierTo(
          controlX,
          controlY,
          nextX - 7, // Left edge of next horizontal link
          nextY,
        );

        canvas.drawPath(connectionPath, connectionPaint);
      }
    }

    // Draw connection points at the edges to connect with cards
    // Left connection point
    canvas.drawCircle(
      Offset(5, centerY),
      3,
      Paint()
        ..style = PaintingStyle.fill
        ..color = const Color(0xFF7B68EE),
    );

    // Right connection point
    canvas.drawCircle(
      Offset(size.width - 5, centerY),
      3,
      Paint()
        ..style = PaintingStyle.fill
        ..color = const Color(0xFF7B68EE),
    );

    // Draw small connection dots between links for better visual effect
    for (int i = 0; i < 5; i++) {
      final x = (i + 1.5) * size.width / 7;
      double y = centerY;

      if (isScrolling) {
        y = centerY + math.sin((x / size.width * 6 * math.pi) + waveOffset) * 6;
      }

      canvas.drawCircle(
        Offset(x, y),
        1.2,
        Paint()
          ..style = PaintingStyle.fill
          ..color = const Color(0xFF9C27B0),
      );
    }
  }

  @override
  bool shouldRepaint(ChainWavePainter oldDelegate) {
    return oldDelegate.waveOffset != waveOffset ||
        oldDelegate.isScrolling != isScrolling;
  }
}
