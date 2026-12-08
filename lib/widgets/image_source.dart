import 'package:flutter/widgets.dart';

ImageProvider<Object>? imageProviderForSource(String? source) {
  final value = source?.trim() ?? '';
  if (value.isEmpty) return null;

  final uri = Uri.tryParse(value);
  if (uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty) {
    return NetworkImage(value);
  }
  return AssetImage(value);
}
