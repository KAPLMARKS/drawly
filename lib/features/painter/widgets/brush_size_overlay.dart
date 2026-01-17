import 'package:flutter/material.dart';

class BrushSizeOverlay extends StatefulWidget {
  const BrushSizeOverlay({
    super.key,
    required this.position,
    required this.initialSize,
    required this.color,
    required this.onSizeChanged,
    required this.onDismiss,
  });

  final Offset position;
  final double initialSize;
  final Color color;
  final void Function(double size) onSizeChanged;
  final VoidCallback onDismiss;

  @override
  State<BrushSizeOverlay> createState() => _BrushSizeOverlayState();
}

class _BrushSizeOverlayState extends State<BrushSizeOverlay> {
  late double _currentSize;

  @override
  void initState() {
    super.initState();
    _currentSize = widget.initialSize;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: widget.onDismiss,
            child: Container(color: Colors.transparent),
          ),
        ),
        Positioned(
          left: widget.position.dx - 140,
          top: widget.position.dy + 50,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 180,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: Colors.black,
                      inactiveTrackColor: Colors.grey,
                      thumbColor: Colors.black,
                    ),
                    child: Slider(
                      value: _currentSize,
                      min: 2,
                      max: 24,
                      onChanged: (value) {
                        setState(() => _currentSize = value);
                        widget.onSizeChanged(value);
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: _currentSize,
                    height: _currentSize,
                    decoration: BoxDecoration(
                      color: widget.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
