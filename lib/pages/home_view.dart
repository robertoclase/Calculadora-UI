import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final buttonSize = (width - 48) / 4;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CircleIconButton(
                    icon: Icons.menu,
                    backgroundColor: const Color(0xFF2C2C2C),
                  ),
                  _CircleIconButton(
                    icon: Icons.calculate,
                    backgroundColor: const Color(0xFF2C2C2C),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '38,670÷50,000',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '0.7734',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 56,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
              _KeypadGrid(buttonSize: buttonSize),
            ],
          ),
        ),
      ),
    );
  }
}

class _KeypadGrid extends StatelessWidget {
  const _KeypadGrid({required this.buttonSize});

  final double buttonSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _KeypadRow(
          buttonSize: buttonSize,
          children: const [
            _CalcButton(label: '⌫', tone: _ButtonTone.dark),
            _CalcButton(label: 'AC', tone: _ButtonTone.dark),
            _CalcButton(label: '%', tone: _ButtonTone.dark),
            _CalcButton(label: '÷', tone: _ButtonTone.accent),
          ],
        ),
        const SizedBox(height: 12),
        _KeypadRow(
          buttonSize: buttonSize,
          children: const [
            _CalcButton(label: '7', tone: _ButtonTone.dark),
            _CalcButton(label: '8', tone: _ButtonTone.dark),
            _CalcButton(label: '9', tone: _ButtonTone.dark),
            _CalcButton(label: '×', tone: _ButtonTone.accent),
          ],
        ),
        const SizedBox(height: 12),
        _KeypadRow(
          buttonSize: buttonSize,
          children: const [
            _CalcButton(label: '4', tone: _ButtonTone.dark),
            _CalcButton(label: '5', tone: _ButtonTone.dark),
            _CalcButton(label: '6', tone: _ButtonTone.dark),
            _CalcButton(label: '−', tone: _ButtonTone.accent),
          ],
        ),
        const SizedBox(height: 12),
        _KeypadRow(
          buttonSize: buttonSize,
          children: const [
            _CalcButton(label: '1', tone: _ButtonTone.dark),
            _CalcButton(label: '2', tone: _ButtonTone.dark),
            _CalcButton(label: '3', tone: _ButtonTone.dark),
            _CalcButton(label: '+', tone: _ButtonTone.accent),
          ],
        ),
        const SizedBox(height: 12),
        _KeypadRow(
          buttonSize: buttonSize,
          children: const [
            _CalcButton(label: '+/−', tone: _ButtonTone.dark),
            _CalcButton(label: '0', tone: _ButtonTone.dark),
            _CalcButton(label: '.', tone: _ButtonTone.dark),
            _CalcButton(label: '=', tone: _ButtonTone.accent),
          ],
        ),
      ],
    );
  }
}

class _KeypadRow extends StatelessWidget {
  const _KeypadRow({required this.children, required this.buttonSize});

  final List<Widget> children;
  final double buttonSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: children
          .map(
            (child) => SizedBox(
              width: buttonSize,
              height: buttonSize,
              child: child,
            ),
          )
          .toList(),
    );
  }
}

enum _ButtonTone { dark, accent }

class _CalcButton extends StatelessWidget {
  const _CalcButton({required this.label, required this.tone});

  final String label;
  final _ButtonTone tone;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = tone == _ButtonTone.accent
        ? const Color(0xFFFF9F0A)
        : const Color(0xFF3A3A3A);
    final textColor = Colors.white;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: label.length > 2 ? 20 : 26,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    required this.backgroundColor,
  });

  final IconData icon;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Icon(
          icon,
          color: Colors.white,
          size: 22,
        ),
      ),
    );
  }
}