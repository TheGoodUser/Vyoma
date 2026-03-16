class SearchResult {
  String? id;
  String? title;

  SearchResult({this.id, this.title,});

  SearchResult.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
  }
}
