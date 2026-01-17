import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';

class ImageItem {
  final String id;
  final String name;
  final DateTime date;
  final String author;
  final String imageData;

  Uint8List? _cachedBytes;

  ImageItem({
    required this.id,
    required this.name,
    required this.date,
    required this.author,
    required this.imageData,
  });

  Uint8List get bytes {
    _cachedBytes ??= base64Decode(imageData);
    return _cachedBytes!;
  }

  factory ImageItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ImageItem(
      id: doc.id,
      name: data['name'] ?? '',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      author: data['author'] ?? '',
      imageData: data['imageData'] ?? '',
    );
  }
}
