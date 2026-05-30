import 'package:flutter/foundation.dart';

import '../models/announcement.dart';
import '../models/category.dart';
import '../services/api_service.dart';

class AnnouncementProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  String? _token;
  List<Announcement> announcements = [];
  List<AnnouncementCategory> categories = [];
  bool isLoading = false;
  String? errorMessage;

  void setToken(String? token) {
    if (_token == token) return;
    _token = token;
    if (token == null) {
      announcements = [];
      categories = [];
    }
  }

  Future<void> loadAnnouncements({String search = '', int? categoryId}) async {
    if (_token == null) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final data = await _api.getJson(
        '/announcements',
        token: _token,
        query: {
          'search': search,
          'category_id': categoryId?.toString(),
          'per_page': '50',
        },
      );

      announcements = (data['data'] as List)
          .map((item) => Announcement.fromJson(item as Map<String, dynamic>))
          .toList();
    } on ApiException catch (error) {
      errorMessage = error.message;
    } catch (_) {
      errorMessage = 'Unable to load announcements.';
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadCategories() async {
    if (_token == null) return;

    try {
      final data = await _api.getJson('/categories', token: _token);
      categories = (data['data'] as List)
          .map(
            (item) =>
                AnnouncementCategory.fromJson(item as Map<String, dynamic>),
          )
          .toList();
      notifyListeners();
    } catch (_) {
      return;
    }
  }

  Future<bool> saveAnnouncement({
    int? id,
    required String title,
    required String content,
    required int categoryId,
  }) async {
    if (_token == null) return false;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final body = {
        'title': title,
        'content': content,
        'category_id': categoryId,
      };

      if (id == null) {
        await _api.postJson('/announcements', body, token: _token);
      } else {
        await _api.putJson('/announcements/$id', body, token: _token);
      }

      await loadAnnouncements();
      return true;
    } on ApiException catch (error) {
      errorMessage = error.message;
    } catch (_) {
      errorMessage = 'Unable to save announcement.';
    }

    isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> deleteAnnouncement(int id) async {
    if (_token == null) return false;

    try {
      await _api.deleteJson('/announcements/$id', token: _token);
      announcements.removeWhere((announcement) => announcement.id == id);
      notifyListeners();
      return true;
    } on ApiException catch (error) {
      errorMessage = error.message;
    } catch (_) {
      errorMessage = 'Unable to delete announcement.';
    }

    notifyListeners();
    return false;
  }
}
