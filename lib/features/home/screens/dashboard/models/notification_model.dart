class NotificationModel {
  String? id;
  String? type;
  String? timestamp;
  String? title;
  String? sender;
  String? articleId;
  String? articleTitle;
  String? message;
  String? actionRequired;
  bool messageRead = false;

  NotificationModel({
    this.id,
    this.type,
    this.timestamp,
    this.title,
    this.sender,
    this.articleId,
    this.articleTitle,
    this.message,
    this.actionRequired,
    this.messageRead = false,
  });

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    timestamp = json['timestamp'];
    title = json['title'];
    sender = json['sender'];
    articleId = json['article_id'];
    articleTitle = json['article_title'];
    message = json['message'];
    actionRequired = json['action_required'];
    messageRead = json['message_read'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['timestamp'] = timestamp;
    data['title'] = title;
    data['sender'] = sender;
    data['article_id'] = articleId;
    data['article_title'] = articleTitle;
    data['message'] = message;
    data['action_required'] = actionRequired;
    data['message_read'] = messageRead;
    return data;
  }
}
