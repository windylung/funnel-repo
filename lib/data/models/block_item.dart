// BlockItem — 카드 내부 세부 항목
// url이 있으면 해당 Row를 탭 시 직접 실행, 없으면 부모 카드 url 사용

class BlockItem {
  const BlockItem({
    required this.title,
    required this.subtitle,
    this.url,
  });

  final String title;
  final String subtitle;
  final String? url;

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
        if (url != null) 'url': url,
      };

  factory BlockItem.fromJson(Map<String, dynamic> json) {
    final title = json['title'];
    final subtitle = json['subtitle'];
    if (title is! String || subtitle is! String) {
      throw const FormatException('BlockItem: title/subtitle missing');
    }
    final url = json['url'];
    return BlockItem(
      title: title,
      subtitle: subtitle,
      url: url is String ? url : null,
    );
  }

  BlockItem copyWith({String? title, String? subtitle, String? url}) =>
      BlockItem(
        title: title ?? this.title,
        subtitle: subtitle ?? this.subtitle,
        url: url ?? this.url,
      );
}
