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

  static const int _cols = 12;
  static const int _rows = 10;

  static List<Color> _generateColorPalette() {
    final colors = <Color>[];
    
    for (int row = 0; row < _rows; row++) {
      // Первая колонка - серые оттенки (от светлого к тёмному)
      final gray = (255 * (1 - row / (_rows - 1))).round();
      colors.add(Color.fromRGBO(gray, gray, gray, 1));
      
      // Остальные 11 колонок - цветовая палитра
      for (int col = 1; col < _cols; col++) {
        // Hue: от голубого (180) через фиолетовый, красный, оранжевый к зелёному (120)
        // Идём: голубой -> синий -> фиолетовый -> красный -> оранжевый -> жёлтый -> зелёный
        final hue = (180 + (col - 1) * 30) % 360;
        
        // Насыщенность высокая
        const saturation = 1.0;
        
        // Яркость: от светлого сверху к тёмному снизу
        final lightness = 0.85 - (row / (_rows - 1)) * 0.65;
        
        colors.add(HSLColor.fromAHSL(
          1.0,
          hue.toDouble(),
          saturation,
          lightness.clamp(0.2, 0.9),
        ).toColor());
      }
    }
    
    return colors;
  }

  static final colors = _generateColorPalette();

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
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: SizedBox(
                width: 192,
                height: 160,
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _cols,
                    mainAxisSpacing: 0,
                    crossAxisSpacing: 0,
                  ),
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _cols * _rows,
                  itemBuilder: (context, index) {
                    final color = colors[index];
                    return GestureDetector(
                      onTap: () => onColorSelected(color),
                      child: Container(color: color),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
