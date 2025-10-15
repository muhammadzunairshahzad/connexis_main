class BasicGroupModel {
  final String groupId;
  final GroupModel? groupModel;

  BasicGroupModel({required this.groupId, required this.groupModel});

  factory BasicGroupModel.fromJson(Map<String, dynamic> json) {
    return BasicGroupModel(
      groupId: json['groupId'],
      groupModel: json.containsKey('tbGroupModel') && json['city'] != null
          ? GroupModel.fromJson(json['tbGroupModel'])
          : null,
    );
  }
}

class GroupModel {
  final String groupId;
  final String plateNo;

  GroupModel({required this.groupId, required this.plateNo});

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    return GroupModel(
      groupId: json['groupId'],
      plateNo: json['plateNo'],
    );
  }
}

class BasicGroupListModel {
  final String groupId;
  final String groupName;

  BasicGroupListModel({required this.groupId, required this.groupName});

  @override
  String toString() {
    return groupName;
  }
}
