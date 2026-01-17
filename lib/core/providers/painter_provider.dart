import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:image_painter/image_painter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:drawly/core/services/notification_service.dart';
import 'package:drawly/features/painter/widgets/brush_size_overlay.dart';
import 'package:drawly/features/painter/widgets/color_picker_overlay.dart';

// Provider для рисовалки.
class PainterProvider extends ChangeNotifier {
  static const double _defaultStrokeWidth = 4.0;
  static const int _maxBase64Length = 700000; // лимита в Firestore 1MB
  
  final _imagePicker = ImagePicker();
  final paletteKey = GlobalKey();
  final brushKey = GlobalKey();

  
  ImagePainterController _controller = ImagePainterController(
    color: Colors.black,
    strokeWidth: _defaultStrokeWidth,
    mode: PaintMode.freeStyle,
    fill: true,
  );
  
  Color _currentColor = Colors.black;
  double _currentStrokeWidth = _defaultStrokeWidth;
  File? _backgroundFile;
  Uint8List? _initialImageBytes;
  bool _isSaving = false;
  OverlayEntry? _overlay;
  
  ImagePainterController get controller => _controller;
  File? get backgroundFile => _backgroundFile;
  Uint8List? get initialImageBytes => _initialImageBytes;
  bool get isSaving => _isSaving;
  bool get hasInitialImage => _initialImageBytes != null;
  Color get color => _currentColor;
  double get strokeWidth => _currentStrokeWidth;

  Offset _positionOf(GlobalKey key) {
    final box = key.currentContext!.findRenderObject() as RenderBox;
    return box.localToGlobal(Offset.zero);
  }

  void hideOverlay() {
    _overlay?.remove();
    _overlay = null;
  }

  void showBrushOverlay(BuildContext context) {
    hideOverlay();
    _overlay = OverlayEntry(
      builder: (_) => BrushSizeOverlay(
        position: _positionOf(brushKey),
        initialSize: _currentStrokeWidth,
        color: _currentColor,
        onSizeChanged: setStrokeWidth,
        onDismiss: hideOverlay,
      ),
    );
    Overlay.of(context).insert(_overlay!);
  }

  void showColorOverlay(BuildContext context) {
    hideOverlay();
    _overlay = OverlayEntry(
      builder: (_) => ColorPickerOverlay(
        position: _positionOf(paletteKey),
        onColorSelected: (color) {
          setColor(color);
          hideOverlay();
        },
        onDismiss: hideOverlay,
      ),
    );
    Overlay.of(context).insert(_overlay!);
  }

  @override
  void dispose() {
    hideOverlay();
    super.dispose();
  }

  void initWithImage(Uint8List? bytes) {
    if (bytes != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        loadFromBytes(bytes);
      });
    }
  }

  Future<void> createWhiteCanvas(double width, double height) async {
    if (_backgroundFile != null) return;
    
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paint = Paint()..color = Colors.white;
    canvas.drawRect(Rect.fromLTWH(0, 0, width, height), paint);
    
    final picture = recorder.endRecording();
    final img = await picture.toImage(width.toInt(), height.toInt());
    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
    
    if (byteData != null) {
      final bytes = byteData.buffer.asUint8List();
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/white_canvas_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(bytes);
      
      _backgroundFile = file;
      _recreateController();
      notifyListeners();
    }
  }

  // Загрузка изображение из байтов 
  Future<void> loadFromBytes(Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/edit_${DateTime.now().millisecondsSinceEpoch}.png');
    await file.writeAsBytes(bytes);
    
    _backgroundFile = file;
    _initialImageBytes = bytes;
    _recreateController();
    notifyListeners();
  }

  void setColor(Color color) {
    _currentColor = color;
    _controller.setColor(color);
    notifyListeners();
  }

  void setStrokeWidth(double width) {
    _currentStrokeWidth = width;
    _controller.setStrokeWidth(width);
    notifyListeners();
  }

  void setBrushMode() {
    _controller.setMode(PaintMode.freeStyle);
    notifyListeners();
  }

  void setEraserMode() {
    _currentColor = Colors.white;
    _controller.setColor(Colors.white);
    _controller.setMode(PaintMode.freeStyle);
    notifyListeners();
  }

  Future<void> pickImageFromGallery() async {
    final file = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (file == null) return;
    
    _backgroundFile = File(file.path);
    _recreateController();
    notifyListeners();
  }

  void clearBackground() {
    _backgroundFile = null;
    _recreateController();
    notifyListeners();
  }

  Future<Uint8List?> exportImage() async {
    return await _controller.exportImage();
  }

  Future<void> shareImage() async {
    final bytes = await exportImage();
    if (bytes == null) {
      debugPrint('shareImage: bytes is null');
      return;
    }

    final file = await _writeTempFile(bytes);
    if (file == null) {
      debugPrint('shareImage: file is null');
      return;
    }

    debugPrint('shareImage: sharing file ${file.path}');
    
    try {
      ShareParams params = ShareParams(
        text: 'Моё изображение',
        files: [XFile(file.path)],
      );
      await SharePlus.instance.share(params);
    } catch (e) {
      debugPrint('shareImage error: $e');
      await _saveToGallery(bytes);
    }
  }

  // сохранение изображения
  Future<void> saveImage() async {
    if (_isSaving) return;
    
    debugPrint('saveImage: starting...');
    
    final bytes = await exportImage();
    if (bytes == null) {
      debugPrint('saveImage: bytes is null');
      return;
    }
    
    debugPrint('saveImage: got ${bytes.length} bytes');

    _isSaving = true;
    notifyListeners();

    try {
      await _performSave(bytes);
    } catch (e, stack) {
      debugPrint('saveImage error: $e');
      debugPrint('saveImage stack: $stack');
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  void _recreateController() {
    _controller = ImagePainterController(
      color: _currentColor,
      strokeWidth: _currentStrokeWidth,
      mode: PaintMode.freeStyle,
    );
  }

  // запись байт во временный файл
  Future<File?> _writeTempFile(Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File(
      '${dir.path}/paint_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  // сохранение изображения в галерею
  Future<void> _saveToGallery(Uint8List bytes) async {
    await ImageGallerySaver.saveImage(bytes);
  }

  // выполнение сохранения: галерея + Firestore + уведомление
  Future<void> _performSave(Uint8List bytes) async {
    final file = await _writeTempFile(bytes);
    if (file == null) {
      debugPrint('saveImage: file is null');
      return;
    }
    
    // сохранение в галерею
    try {
      debugPrint('saveImage: saving to gallery...');
      await _saveToGallery(bytes);
      debugPrint('saveImage: saved to gallery');
    } catch (e) {
      debugPrint('saveImage: gallery save failed (expected on simulator): $e');
    }

    // сохранение в Firestore
    await _saveToFirestore(bytes);
    
    // показ уведомления
    debugPrint('saveImage: showing notification...');
    await NotificationService.showSavedNotification();
    debugPrint('saveImage: DONE!');
  }

  // сохранение изображения в Firestore
  Future<void> _saveToFirestore(Uint8List bytes) async {
    debugPrint('saveImage: saving to Firestore...');
    
    final user = FirebaseAuth.instance.currentUser;
    debugPrint('saveImage: current user: ${user?.email ?? "NOT LOGGED IN"}');
    
    if (user == null) {
      debugPrint('saveImage: ERROR - user not authenticated!');
      return;
    }
    
    final fileName = 'image_${DateTime.now().millisecondsSinceEpoch}.png';
    
    try {
      // сжатие изображения для Firestore
      var compressedBytes = await _compressImage(bytes, maxWidth: 400);
      var base64Image = base64Encode(compressedBytes);
      debugPrint('saveImage: compressed to ${compressedBytes.length} bytes, base64: ${base64Image.length} chars');
      
      // продолжение сжатия если всё ещё слишком большое
      int maxWidth = 300;
      while (base64Image.length > _maxBase64Length && maxWidth >= 100) {
        debugPrint('saveImage: still too large, trying maxWidth: $maxWidth');
        compressedBytes = await _compressImage(bytes, maxWidth: maxWidth);
        base64Image = base64Encode(compressedBytes);
        debugPrint('saveImage: new size: ${base64Image.length} chars');
        maxWidth -= 50;
      }
      
      // Сохраняем документ с мета  данными и изображением
      await FirebaseFirestore.instance.collection('images').add({
        'name': fileName,
        'date': Timestamp.now(),
        'author': user.displayName ?? user.email ?? 'Unknown',
        'imageData': base64Image,
      });
      debugPrint('saveImage: saved to Firestore!');
    } catch (firebaseError) {
      debugPrint('saveImage: FIREBASE ERROR: $firebaseError');
    }
  }

  /// Сжимаем изображение до указанной максимальной ширины
  Future<Uint8List> _compressImage(Uint8List bytes, {int maxWidth = 800}) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final image = frame.image;
    
    double scale = 1.0;
    if (image.width > maxWidth) {
      scale = maxWidth / image.width;
    }
    
    final newWidth = (image.width * scale).toInt();
    final newHeight = (image.height * scale).toInt();
    
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      Rect.fromLTWH(0, 0, newWidth.toDouble(), newHeight.toDouble()),
      Paint()..filterQuality = FilterQuality.high,
    );
    
    final picture = recorder.endRecording();
    final resizedImage = await picture.toImage(newWidth, newHeight);
    
    final byteData = await resizedImage.toByteData(format: ui.ImageByteFormat.png);
    
    return byteData?.buffer.asUint8List() ?? bytes;
  }

}
