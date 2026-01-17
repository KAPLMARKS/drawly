import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:drawly/core/models/image_item.dart';
import 'package:drawly/core/services/connectivity_service.dart';

export 'package:drawly/core/models/image_item.dart';

enum GalleryState {
  loading,
  loaded,
  noConnection,
  error,
}

class GalleryProvider extends ChangeNotifier {
  List<ImageItem> _images = [];
  GalleryState _state = GalleryState.loading;

  List<ImageItem> get images => _images;
  GalleryState get state => _state;
  bool get isLoading => _state == GalleryState.loading;
  bool get hasImages => _images.isNotEmpty;

  GalleryProvider() {
    loadImages();
  }

  Future<void> loadImages() async {
    _state = GalleryState.loading;
    notifyListeners();

    final hasConnection = await ConnectivityService().checkConnection();
    if (!hasConnection) {
      _state = GalleryState.noConnection;
      notifyListeners();
      return;
    }

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        _images = [];
        _state = GalleryState.loaded;
        notifyListeners();
        return;
      }

      final userEmail = user.displayName ?? user.email ?? 'Unknown';

      final snapshot = await FirebaseFirestore.instance
          .collection('images')
          .where('author', isEqualTo: userEmail)
          .orderBy('date', descending: true)
          .get();

      _images = snapshot.docs.map(ImageItem.fromFirestore).toList();
      _state = GalleryState.loaded;
    } catch (e) {
      debugPrint('GalleryProvider: error loading images: $e');
      _state = GalleryState.error;
      _images = [];
    } finally {
      notifyListeners();
    }
  }
}
