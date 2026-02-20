import 'package:equatable/equatable.dart';

/// Live Stream Events
abstract class LiveStreamEvent extends Equatable {
  const LiveStreamEvent();

  @override
  List<Object?> get props => [];
}

/// Create a new live stream
class CreateLiveStreamEvent extends LiveStreamEvent {
  final String title;
  final String? description;

  const CreateLiveStreamEvent({
    required this.title,
    this.description,
  });

  @override
  List<Object?> get props => [title, description];
}

/// Delete/End current live stream
class DeleteLiveStreamEvent extends LiveStreamEvent {
  final String streamId;

  const DeleteLiveStreamEvent({required this.streamId});

  @override
  List<Object?> get props => [streamId];
}

/// Load current live stream
class LoadCurrentLiveStreamEvent extends LiveStreamEvent {
  const LoadCurrentLiveStreamEvent();
}
