enum NotificationTypes {
  workApplication("work_application"),
  articlePush("article_push");

  final String label;

  const NotificationTypes(this.label);
}