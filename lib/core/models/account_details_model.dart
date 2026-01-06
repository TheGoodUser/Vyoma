class AccountDetailsModel {
  String? id;
  String? profileId;
  String? avatarUrl;
  String? name;
  String? role;
  String? email;
  String? phone;
  String? createdAt;
  String? channelId;
  String? channelName;
  String? channelEmail;
  String? channelLogo;
  String? channelUrl;
  Map<String, dynamic>? channelSocials;
  bool onBoardComplete = false;

  AccountDetailsModel({
    this.id,
    this.profileId,
    this.avatarUrl,
    this.name,
    this.role,
    this.email,
    this.phone,
    this.createdAt,
    this.channelId,
    this.channelName,
    this.channelEmail,
    this.channelLogo,
    this.channelUrl,
    this.channelSocials,
    this.onBoardComplete = false,
  });

  AccountDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    profileId = json['profileId'];
    avatarUrl = json['avatarUrl'];
    name = json['name'];
    role = json['role'];
    email = json['email'];
    phone = json['phone'];
    createdAt = json['createdAt'];
    channelId = json['channelId'];
    channelName = json['channelName'];
    channelEmail = json['channelEmail'];
    channelLogo = json['channelLogo'];
    channelUrl = json['channel_url'];
    channelSocials = json['channelSocials'];
    onBoardComplete = json['onBoardComplete'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['profileId'] = profileId;
    data['avatarUrl'] = avatarUrl;
    data['name'] = name;
    data['role'] = role;
    data['email'] = email;
    data['phone'] = phone;
    data['createdAt'] = createdAt;
    data['channelId'] = channelId;
    data['channelName'] = channelName;
    data['channelEmail'] = channelEmail;
    data['channelLogo'] = channelLogo;
    data['channel_url'] = channelUrl;
    data['channelSocials'] = channelSocials;
    data['onBoardComplete'] = onBoardComplete;
    return data;
  }
}
