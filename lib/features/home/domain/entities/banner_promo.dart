import 'package:equatable/equatable.dart';

class BannerPromo extends Equatable {
  const BannerPromo({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.subtitle,
  });

  final String id;
  final String title;
  final String imageUrl;
  final String? subtitle;

  @override
  List<Object?> get props => [id, title, imageUrl, subtitle];
}
