class AuthorModel {
  String? authorImage;
  String? author;
  String? position;
  String? authorBio;
  String? email;
  String? phone;

  AuthorModel({
    this.authorImage,
    this.author,
    this.position,
    this.authorBio,
    this.email,
    this.phone,
  });

  AuthorModel.fromJson(Map<String, dynamic> json) {
    authorImage = json['authorImage'];
    author = json['author'];
    position = json['position'];
    authorBio = json['authorBio'];
    email = json['email'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['authorImage'] = authorImage;
    data['author'] = author;
    data['position'] = position;
    data['authorBio'] = authorBio;
    data['email'] = email;
    data['phone'] = phone;
    return data;
  }
}
