import 'package:flutter/material.dart';

class ColorPickerOverlay extends StatelessWidget {
  const ColorPickerOverlay({
    super.key,
    required this.position,
    required this.onColorSelected,
    required this.onDismiss,
  });

  final Offset position;
  final void Function(Color color) onColorSelected;
  final VoidCallback onDismiss;

  static const _swatches = [
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.lightBlue,
    Colors.cyan,
    Colors.teal,
    Colors.green,
    Colors.lightGreen,
    Colors.lime,
    Colors.yellow,
    Colors.amber,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
    Colors.grey,
    Colors.blueGrey,
  ];

  static const _shades = [50, 100, 200, 300, 400, 500, 600, 700, 800, 900];

  static final colors = [
    Colors.white,
    Colors.black,
    ..._swatches.expand((swatch) => _shades.map((shade) => swatch[shade]!)),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: onDismiss,
          child: Container(color: Colors.transparent),
        ),
        Positioned(
          left: position.dx - 220,
          top: position.dy + 50,
          child: Material(
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
            child: SizedBox(
              width: 216,
              height: 180,
              child: GridView.count(
                crossAxisCount: 12,
                physics: const NeverScrollableScrollPhysics(),
                children: colors
                    .take(120)
                    .map(
                      (color) => GestureDetector(
                        onTap: () => onColorSelected(color),
                        child: Container(color: color),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
