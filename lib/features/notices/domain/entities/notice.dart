import 'package:flutter/foundation.dart';

@immutable
class Notice {
  final String id;
  final String category;
  final String titleEn;
  final String titleBn;
  final String bodyEn;
  final String bodyBn;
  final DateTime publishedAt;
  final bool isRead;

  const Notice({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.publishedAt,
    required this.isRead,
  });

  Notice copyWith({
    String? id,
    String? category,
    String? titleEn,
    String? titleBn,
    String? bodyEn,
    String? bodyBn,
    DateTime? publishedAt,
    bool? isRead,
  }) {
    return Notice(
      id: id ?? this.id,
      category: category ?? this.category,
      titleEn: titleEn ?? this.titleEn,
      titleBn: titleBn ?? this.titleBn,
      bodyEn: bodyEn ?? this.bodyEn,
      bodyBn: bodyBn ?? this.bodyBn,
      publishedAt: publishedAt ?? this.publishedAt,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Notice &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          category == other.category &&
          titleEn == other.titleEn &&
          titleBn == other.titleBn &&
          bodyEn == other.bodyEn &&
          bodyBn == other.bodyBn &&
          publishedAt == other.publishedAt &&
          isRead == other.isRead;

  @override
  int get hashCode =>
      id.hashCode ^
      category.hashCode ^
      titleEn.hashCode ^
      titleBn.hashCode ^
      bodyEn.hashCode ^
      bodyBn.hashCode ^
      publishedAt.hashCode ^
      isRead.hashCode;
}
