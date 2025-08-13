import 'package:flutter/material.dart';

class TypewriterTextWidget extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration typingSpeed;
  final Duration cursorBlinkSpeed;

  const TypewriterTextWidget({
    super.key,
    required this.text,
    required this.style,
    this.typingSpeed = const Duration(milliseconds: 100),
    this.cursorBlinkSpeed = const Duration(milliseconds: 500),
  });

  @override
  State<TypewriterTextWidget> createState() => _TypewriterTextWidgetState();
}

class _TypewriterTextWidgetState extends State<TypewriterTextWidget>
    with TickerProviderStateMixin {
  late AnimationController _typingController;
  late AnimationController _cursorController;
  late Animation<int> _typingAnimation;
  late Animation<double> _cursorAnimation;

  @override
  void initState() {
    super.initState();

    _typingController = AnimationController(
      duration: Duration(
          milliseconds: widget.text.length * widget.typingSpeed.inMilliseconds),
      vsync: this,
    );

    _cursorController = AnimationController(
      duration: widget.cursorBlinkSpeed,
      vsync: this,
    );

    _typingAnimation = IntTween(
      begin: 0,
      end: widget.text.length,
    ).animate(CurvedAnimation(
      parent: _typingController,
      curve: Curves.easeInOut,
    ));

    _cursorAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _cursorController,
      curve: Curves.easeInOut,
    ));

    _startAnimation();
  }

  void _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _typingController.forward();
    _cursorController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _typingController.dispose();
    _cursorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_typingAnimation, _cursorAnimation]),
      builder: (context, child) {
        final displayText = widget.text.substring(0, _typingAnimation.value);
        final showCursor = _cursorAnimation.value > 0.5;

        return RichText(
          text: TextSpan(
            style: widget.style,
            children: [
              TextSpan(text: displayText),
              TextSpan(
                text: showCursor ? '|' : ' ',
                style: widget.style.copyWith(
                  color: widget.style.color?.withOpacity(
                    showCursor ? 1.0 : 0.0,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
