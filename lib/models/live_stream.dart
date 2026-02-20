import 'package:equatable/equatable.dart';

/// Live Stream Model
class LiveStream extends Equatable {
  final String streamId;
  final String streamKey;
  final String title;
  final String? hlsUrl; 
  final String? description;
  final String status;
  final DateTime createdAt;
  final DateTime? startedAt; 
  final DateTime? endedAt;

  const LiveStream({
    required this.streamId,
    required this.streamKey,
    required this.title,
    this.hlsUrl,
    this.description,
    required this.status,
    required this.createdAt,
    this.startedAt,
    this.endedAt,
  });

  factory LiveStream.fromJson(Map<String, dynamic> json) {
    return LiveStream(
      streamId: json['id'] as String,
      streamKey: json['streamKey'] as String,
      title: json['title'] as String,
      hlsUrl: json['hlsUrl'] as String?, 
      description: json['description'] as String?, 
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      startedAt: json['startedAt'] != null
          ? DateTime.parse(json['startedAt'] as String)
          : null,
      endedAt: json['endedAt'] != null
          ? DateTime.parse(json['endedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'streamId': streamId,
      'streamKey': streamKey,
      'title': title,
      'description': description,
      'status': status,
      'hlsUrl': hlsUrl,
      'createdAt': createdAt.toIso8601String(),
      'startedAt': startedAt?.toIso8601String(),
      'endedAt': endedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
        streamId,
        streamKey,
        title,
        description,
        status,
        hlsUrl,
        createdAt,
        startedAt,
        endedAt,
      ];

  bool get isLive => status == 'live';
  bool get isPending => status == 'pending';
  bool get isEnded => status == 'ended';
}
