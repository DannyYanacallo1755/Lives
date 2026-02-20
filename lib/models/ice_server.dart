/// ICE Server Model
class IceServer {
  final List<String> urls;
  final String? username;
  final String? credential;

  const IceServer({
    required this.urls,
    this.username,
    this.credential,
  });

  factory IceServer.fromJson(Map<String, dynamic> json) {
    final urlsData = json['urls'];
    final List<String> urlsList;
    
    if (urlsData is String) {
      urlsList = [urlsData];
    } else if (urlsData is List) {
      urlsList = List<String>.from(urlsData);
    } else {
      urlsList = [];
    }

    return IceServer(
      urls: urlsList,
      username: json['username'] as String?,
      credential: json['credential'] as String?,
    );
  }

  Map<String, dynamic> toWebRTCFormat() {
    final map = <String, dynamic>{
      'urls': urls,
    };

    if (username != null) {
      map['username'] = username;
    }

    if (credential != null) {
      map['credential'] = credential;
    }

    return map;
  }

  bool get isTurnServer => username != null && credential != null;
  bool get isStunServer => username == null && credential == null;
}