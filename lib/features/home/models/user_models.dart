class UserModelClass {
  int? userId;
  int? id;
  String? title;
  String? body;

  UserModelClass({this.userId, this.id, this.title, this.body});

  UserModelClass.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    id = json['id'];
    title = json['title'];
    body = json['body'];
  }
}
