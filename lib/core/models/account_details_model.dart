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
  String? dob;
  String? bloodGroup;
  String? registrationNo;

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
    this.dob,
    this.bloodGroup,
    this.registrationNo,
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
    channelUrl = json['channelUrl'];
    channelSocials = json['channelSocials'];
    onBoardComplete = json['onBoardComplete'];
    dob = json['dob'];
    bloodGroup = json['bloodGroup'];
    registrationNo = json['registrationNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (data['id'] != null) data['id'] = id;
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
    data['channelUrl'] = channelUrl;
    data['channelSocials'] = channelSocials;
    data['onBoardComplete'] = onBoardComplete;
    data['dob'] = dob;
    data['bloodGroup'] = bloodGroup;
    data['registrationNo'] = registrationNo;
    return data;
  }
}
