class UserService {
  final String? userName;
  UserService({this.userName});

  String get greeting =>  "Hello baby $userName";
}
