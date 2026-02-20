import 'package:equatable/equatable.dart';
import '../../../../models/live_stream.dart';

/// Live Stream States
abstract class LiveStreamState extends Equatable {
  const LiveStreamState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class LiveStreamInitial extends LiveStreamState {
  const LiveStreamInitial();
}

/// Loading state
class LiveStreamLoading extends LiveStreamState {
  const LiveStreamLoading();
}

/// Stream created successfully
class LiveStreamCreated extends LiveStreamState {
  final LiveStream liveStream;

  const LiveStreamCreated({required this.liveStream});

  @override
  List<Object?> get props => [liveStream];
}

/// Stream loaded
class LiveStreamLoaded extends LiveStreamState {
  final LiveStream? liveStream;

  const LiveStreamLoaded({this.liveStream});

  @override
  List<Object?> get props => [liveStream];
}

/// Stream deleted/ended
class LiveStreamDeleted extends LiveStreamState {
  const LiveStreamDeleted();
}

/// Error state
class LiveStreamError extends LiveStreamState {
  final String message;

  const LiveStreamError({required this.message});

  @override
  List<Object?> get props => [message];
}
